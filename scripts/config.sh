#!/usr/bin/env bash
set -Eeuo pipefail

S3_BUCKET="migration-s3-767397912281"
DB_NAME="sakila"
SRC_LOGIN="source"
AURORA_LOGIN="aurora"
REPL_USER="repl"
EXPECTED_TABLES=16

WORK_DIR="$HOME/migration/tuan3"
BACKUP_DIR="$WORK_DIR/backups"
RESTORE_DIR="$WORK_DIR/restore"
RESULT_DIR="$WORK_DIR/ketqua"
LOG_DIR="$WORK_DIR/logs"
mkdir -p "$BACKUP_DIR" "$RESTORE_DIR" "$RESULT_DIR" "$LOG_DIR"

TS="$(date +%Y%m%d_%H%M%S)"
LOG_FILE="$LOG_DIR/run_$TS.log"

log() { echo "[$(date '+%F %T')] $*" | tee -a "$LOG_FILE"; }
die() { log "LỖI: $*"; exit 1; }

src_mysql()    { mysql --login-path="$SRC_LOGIN" "$@"; }
aurora_mysql() { mysql --login-path="$AURORA_LOGIN" --ssl-mode=REQUIRED "$@"; }

count_to_csv() {
  local fn="$1" out="$2" tables t c
  tables=$("$fn" -N -B -e "SELECT table_name FROM information_schema.tables WHERE table_schema='$DB_NAME' AND table_type='BASE TABLE' ORDER BY table_name;")
  echo "table_name,row_count" > "$out"
  while read -r t; do
    [ -z "$t" ] && continue
    c=$("$fn" -N -B -e "SELECT COUNT(*) FROM \`$DB_NAME\`.\`$t\`;" </dev/null)
    echo "$t,$c" >> "$out"
  done <<< "$tables"
}

show_csv() {
  if command -v column >/dev/null 2>&1; then column -s, -t "$1"; else tr ',' '\t' < "$1"; fi
}
