#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/downtime_$TS.log"
MARKS="$RESULT_DIR/downtime_marks.csv"

case "${1:-}" in
  reset)
    echo "moc,thoi_diem_utc,epoch" > "$MARKS"
    log "Đã tạo mới $MARKS"
    ;;
  mark)
    [ -n "${2:-}" ] || die "Cách dùng: bash 15_downtime.sh mark <TEN_MOC>"
    [ -f "$MARKS" ] || echo "moc,thoi_diem_utc,epoch" > "$MARKS"
    echo "$2,$(date -u +%Y-%m-%dT%H:%M:%SZ),$(date +%s)" >> "$MARKS"
    log "Mốc $2"
    ;;
  report)
    OUT="$RESULT_DIR/downtime_report_$TS.txt"
    awk -F, 'NR == 2 { first = $3 }
             NR > 2  { printf "%-22s -> %-22s : %5d giây\n", prev_name, $1, $3 - prev }
             NR > 1  { prev = $3; prev_name = $1; last = $3 }
             END     { printf "TỔNG DOWNTIME: %d giây\n", last - first }' "$MARKS" | tee "$OUT" | tee -a "$LOG_FILE"
    log "Báo cáo: $OUT"
    ;;
  *)
    die "Cách dùng: bash 15_downtime.sh reset | mark <TEN_MOC> | report"
    ;;
esac
