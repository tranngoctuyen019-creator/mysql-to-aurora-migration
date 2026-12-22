#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/backup_$TS.log"
NAME="sakila_$TS.sql"
DUMP="$BACKUP_DIR/$NAME"

log "Bắt đầu mysqldump -> $DUMP"
START=$(date +%s)
mysqldump --login-path="$SRC_LOGIN" --databases "$DB_NAME" \
  --single-transaction --quick --routines --triggers --events \
  --hex-blob --no-tablespaces --set-gtid-purged=OFF > "$DUMP"
END=$(date +%s)

[ -s "$DUMP" ] || die "File backup rỗng"
tail -n 1 "$DUMP" | grep -q "Dump completed" || die "File backup không hoàn chỉnh"
N=$(grep -c '^CREATE TABLE' "$DUMP" || true)
[ "$N" -ge "$EXPECTED_TABLES" ] || die "File backup chỉ có $N lệnh CREATE TABLE"

sed -i -E 's/DEFINER=`[^`]+`@`[^`]+`//g' "$DUMP"
( cd "$BACKUP_DIR" && sha256sum "$NAME" > "$NAME.sha256" )
log "Dump xong trong $((END - START)) giây, kích thước $(du -h "$DUMP" | cut -f1)"
log "SHA-256: $(cut -d' ' -f1 "$DUMP.sha256")"

aws s3 cp "$DUMP" "s3://$S3_BUCKET/backups/$NAME" | tee -a "$LOG_FILE"
aws s3 cp "$DUMP.sha256" "s3://$S3_BUCKET/backups/$NAME.sha256" | tee -a "$LOG_FILE"
echo "$NAME" | aws s3 cp - "s3://$S3_BUCKET/backups/LATEST"
aws s3 ls "s3://$S3_BUCKET/backups/" | tee -a "$LOG_FILE"
log "Backup thành công: s3://$S3_BUCKET/backups/$NAME"
