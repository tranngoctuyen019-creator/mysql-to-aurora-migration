#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/rollback_$TS.log"
DIR="$(dirname "$0")"
BEFORE="$RESULT_DIR/source_count_latest.csv"
[ -f "$BEFORE" ] || die "Thiếu $BEFORE, hãy chạy 10_count_source.sh trước migration"
cp "$BEFORE" "$RESULT_DIR/source_count_before_rollback.csv"

log "Mở ghi lại MySQL nguồn"
sudo mysql -e "SET GLOBAL super_read_only = OFF; SET GLOBAL read_only = OFF;"
RO=$(sudo mysql -N -B -e "SELECT CONCAT(@@read_only, ',', @@super_read_only);")
log "read_only,super_read_only = $RO"
[ "$RO" = "0,0" ] || die "MySQL nguồn chưa mở ghi"

log "Kiểm tra dữ liệu nguồn còn nguyên"
bash "$DIR/10_count_source.sh"
bash "$DIR/14_compare_counts.sh" "$RESULT_DIR/source_count_before_rollback.csv" "$RESULT_DIR/source_count_latest.csv"
log "ROLLBACK THÀNH CÔNG: MySQL nguồn ghi được và dữ liệu khớp với trước migration"
