#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/migration_$TS.log"
DIR="$(dirname "$0")"

log "=== BẮT ĐẦU MIGRATION ==="
bash "$DIR/10_count_source.sh"

bash "$DIR/15_downtime.sh" reset
bash "$DIR/15_downtime.sh" mark T0_chan_ghi
sudo mysql -e "SET GLOBAL super_read_only = ON;"
log "Đã chặn ghi MySQL nguồn"

bash "$DIR/11_backup_sakila.sh"
bash "$DIR/15_downtime.sh" mark T1_backup_xong

FORCE=1 bash "$DIR/12_restore_aurora_checksum.sh"
bash "$DIR/15_downtime.sh" mark T2_restore_xong

bash "$DIR/13_count_aurora.sh"
if bash "$DIR/14_compare_counts.sh"; then
  bash "$DIR/15_downtime.sh" mark T3_doi_chieu_xong
  bash "$DIR/15_downtime.sh" report
  log "=== MIGRATION THÀNH CÔNG ==="
else
  bash "$DIR/15_downtime.sh" mark T3_doi_chieu_loi
  bash "$DIR/15_downtime.sh" report
  log "=== ĐỐI CHIẾU THẤT BẠI: chạy 16_rollback_check.sh để quay về MySQL nguồn ==="
  exit 1
fi
