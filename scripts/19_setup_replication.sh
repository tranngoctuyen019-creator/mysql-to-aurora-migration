#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/setup_replication_$TS.log"
SOURCE_HOST="$(hostname -I | awk '{print $1}')"
NAME="sakila_repl_$TS.sql"
DUMP="$BACKUP_DIR/$NAME"

read -rsp "Mật khẩu user $REPL_USER trên MySQL nguồn: " REPL_PASS; echo
[ -n "$REPL_PASS" ] || die "Mật khẩu rỗng"

log "Dump ban đầu kèm vị trí binlog, MySQL nguồn vẫn ghi bình thường"
mysqldump --login-path="$SRC_LOGIN" --databases "$DB_NAME" \
  --single-transaction --quick --routines --triggers --events \
  --hex-blob --no-tablespaces --set-gtid-purged=OFF --source-data=2 > "$DUMP"
tail -n 1 "$DUMP" | grep -q "Dump completed" || die "File dump không hoàn chỉnh"
BINLOG_FILE=$(grep -m1 -oE "(MASTER|SOURCE)_LOG_FILE='[^']+'" "$DUMP" | cut -d"'" -f2)
BINLOG_POS=$(grep -m1 -oE "(MASTER|SOURCE)_LOG_POS=[0-9]+" "$DUMP" | cut -d= -f2)
[ -n "$BINLOG_FILE" ] && [ -n "$BINLOG_POS" ] || die "Không đọc được vị trí binlog trong file dump"
log "Vị trí binlog lúc dump: $BINLOG_FILE:$BINLOG_POS"

sed -i -E 's/DEFINER=`[^`]+`@`[^`]+`//g' "$DUMP"
( cd "$BACKUP_DIR" && sha256sum "$NAME" > "$NAME.sha256" )
aws s3 cp "$DUMP" "s3://$S3_BUCKET/backups/$NAME" | tee -a "$LOG_FILE"
aws s3 cp "$DUMP.sha256" "s3://$S3_BUCKET/backups/$NAME.sha256" | tee -a "$LOG_FILE"

log "Nạp bản dump ban đầu vào Aurora"
aurora_mysql -e "CALL mysql.rds_stop_replication;" >/dev/null 2>&1 || true
aurora_mysql -e "CALL mysql.rds_reset_external_source;" >/dev/null 2>&1 || true
aurora_mysql -e "DROP DATABASE IF EXISTS \`$DB_NAME\`;"
START=$(date +%s)
aurora_mysql < "$DUMP"
log "Nạp xong trong $(( $(date +%s) - START )) giây"

log "Thiết lập Aurora làm replica của $SOURCE_HOST"
aurora_mysql -e "CALL mysql.rds_set_external_source('$SOURCE_HOST', 3306, '$REPL_USER', '$REPL_PASS', '$BINLOG_FILE', $BINLOG_POS, 0);"
aurora_mysql -e "CALL mysql.rds_start_replication;"
sleep 10

STATUS=$(aurora_mysql -e "SHOW REPLICA STATUS\G")
grep -E " (Source_Host|Replica_IO_Running|Replica_SQL_Running|Seconds_Behind_Source|Relay_Source_Log_File|Exec_Source_Log_Pos|Last_IO_Error|Last_SQL_Error):" <<< "$STATUS" | tee -a "$LOG_FILE"
grep -q "Replica_IO_Running: Yes" <<< "$STATUS" || die "Replica IO chưa chạy, xem Last_IO_Error"
grep -q "Replica_SQL_Running: Yes" <<< "$STATUS" || die "Replica SQL chưa chạy, xem Last_SQL_Error"
log "REPLICATION ĐANG CHẠY: Aurora đồng bộ liên tục với MySQL nguồn"
