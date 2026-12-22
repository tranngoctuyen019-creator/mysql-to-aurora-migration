#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/restore_$TS.log"
NAME="${1:-$(aws s3 cp "s3://$S3_BUCKET/backups/LATEST" - | tr -d '[:space:]')}"
[ -n "$NAME" ] || die "Không xác định được file backup"

log "Tải $NAME từ S3"
aws s3 cp "s3://$S3_BUCKET/backups/$NAME" "$RESTORE_DIR/$NAME" | tee -a "$LOG_FILE"
aws s3 cp "s3://$S3_BUCKET/backups/$NAME.sha256" "$RESTORE_DIR/$NAME.sha256" | tee -a "$LOG_FILE"
( cd "$RESTORE_DIR" && sha256sum -c "$NAME.sha256" ) | tee -a "$LOG_FILE" || die "Checksum không khớp"

[ "$(aurora_mysql -N -B -e 'SELECT @@innodb_read_only;')" = "0" ] || die "Không phải writer endpoint"
EXISTS=$(aurora_mysql -N -B -e "SELECT COUNT(*) FROM information_schema.schemata WHERE schema_name='$DB_NAME';")
if [ "$EXISTS" != "0" ]; then
  [ "${FORCE:-0}" = "1" ] || die "CSDL $DB_NAME đã có trên Aurora, chạy lại với FORCE=1 để nạp lại"
  log "FORCE=1: xoá CSDL $DB_NAME cũ trên Aurora"
  aurora_mysql -e "DROP DATABASE \`$DB_NAME\`;"
fi

log "Restore vào Aurora"
START=$(date +%s)
aurora_mysql < "$RESTORE_DIR/$NAME"
END=$(date +%s)
N=$(aurora_mysql -N -B -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='$DB_NAME' AND table_type='BASE TABLE';")
log "Restore xong trong $((END - START)) giây, số bảng trên Aurora: $N"
[ "$N" -eq "$EXPECTED_TABLES" ] || die "Số bảng trên Aurora khác $EXPECTED_TABLES"
