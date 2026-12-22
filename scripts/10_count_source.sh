#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/count_source_$TS.log"
OUT="$RESULT_DIR/source_count_$TS.csv"

log "Đếm số dòng MySQL nguồn"
count_to_csv src_mysql "$OUT"
N=$(( $(wc -l < "$OUT") - 1 ))
V=$(src_mysql -N -B -e "SELECT COUNT(*) FROM information_schema.views WHERE table_schema='$DB_NAME';")
show_csv "$OUT" | tee -a "$LOG_FILE"
log "Số bảng: $N, số view: $V"
[ "$N" -eq "$EXPECTED_TABLES" ] || die "Số bảng khác $EXPECTED_TABLES"

cp "$OUT" "$RESULT_DIR/source_count_latest.csv"
log "Kết quả: $OUT"
