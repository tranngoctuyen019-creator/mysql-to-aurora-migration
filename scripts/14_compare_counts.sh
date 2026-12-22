#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/compare_$TS.log"
SRC="${1:-$RESULT_DIR/source_count_latest.csv}"
DST="${2:-$RESULT_DIR/aurora_count_latest.csv}"
OUT="$RESULT_DIR/compare_$TS.csv"
[ -f "$SRC" ] && [ -f "$DST" ] || die "Thiếu file $SRC hoặc $DST"

log "Đối chiếu $(basename "$SRC") với $(basename "$DST")"
{
  echo "table_name,source_rows,target_rows,status"
  awk -F, 'NR==FNR { if (FNR > 1) s[$1] = $2; next }
           FNR > 1 { d[$1] = $2 }
           END {
             for (t in s) print t "," s[t] "," ((t in d) ? d[t] : "-") "," (((t in d) && d[t] == s[t]) ? "PASS" : "FAIL")
             for (t in d) if (!(t in s)) print t ",-," d[t] ",FAIL"
           }' "$SRC" "$DST" | sort
} > "$OUT"

show_csv "$OUT" | tee -a "$LOG_FILE"
FAIL=$(grep -c ',FAIL$' "$OUT" || true)
if [ "$FAIL" -eq 0 ]; then
  log "KẾT QUẢ: PASS - tất cả $(( $(wc -l < "$OUT") - 1 )) bảng khớp"
else
  log "KẾT QUẢ: FAIL - $FAIL bảng không khớp, xem $OUT"
  exit 1
fi
