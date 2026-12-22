#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/cutover_$TS.log"
DIR="$(dirname "$0")"

log "=== CUTOVER GẦN ZERO-DOWNTIME ==="
aurora_mysql -e "SHOW REPLICA STATUS\G" | grep -q "Replica_SQL_Running: Yes" || die "Replication chưa chạy, hãy chạy 19_setup_replication.sh"

bash "$DIR/15_downtime.sh" reset
bash "$DIR/15_downtime.sh" mark T0_chan_ghi
sudo mysql -e "SET GLOBAL super_read_only = ON;"
read -r SRC_FILE SRC_POS < <(sudo mysql -N -B -e "SHOW MASTER STATUS;" | awk '{print $1, $2}')
log "Đã chặn ghi nguồn, vị trí binlog cuối: $SRC_FILE:$SRC_POS"

SYNCED=0
for i in $(seq 1 120); do
  STATUS=$(aurora_mysql -e "SHOW REPLICA STATUS\G")
  F=$(awk '/ Relay_Source_Log_File:/ {print $2}' <<< "$STATUS")
  P=$(awk '/ Exec_Source_Log_Pos:/ {print $2}' <<< "$STATUS")
  if [ "$F" = "$SRC_FILE" ] && [ "$P" = "$SRC_POS" ]; then SYNCED=1; break; fi
  sleep 1
done
[ "$SYNCED" = "1" ] || die "Aurora chưa đuổi kịp nguồn sau 120 giây, chạy 16_rollback_check.sh"
log "Aurora đã đồng bộ tới $F:$P"
bash "$DIR/15_downtime.sh" mark T1_dong_bo_xong

aurora_mysql -e "CALL mysql.rds_stop_replication;"
bash "$DIR/15_downtime.sh" mark T2_chuyen_sang_aurora

bash "$DIR/10_count_source.sh"
bash "$DIR/13_count_aurora.sh"
if bash "$DIR/14_compare_counts.sh"; then
  bash "$DIR/15_downtime.sh" mark T3_doi_chieu_xong
  aurora_mysql -e "CALL mysql.rds_reset_external_source;"
  bash "$DIR/15_downtime.sh" report
  log "=== CUTOVER THÀNH CÔNG: Aurora là CSDL chính ==="
else
  bash "$DIR/15_downtime.sh" mark T3_doi_chieu_loi
  bash "$DIR/15_downtime.sh" report
  log "=== ĐỐI CHIẾU THẤT BẠI: chạy 16_rollback_check.sh để quay về MySQL nguồn ==="
  exit 1
fi
