#!/usr/bin/env bash
S3_BUCKET="migration-s3-767397912281"

mkdir -p ~/migration/backups && cd ~/migration/backups
date -u +"%Y-%m-%dT%H:%M:%SZ" | tee ~/migration/ketqua/downtime_start.txt
sudo mysql -e "SET GLOBAL super_read_only = ON; SELECT @@read_only, @@super_read_only;"

time sudo mysqldump --databases sakila --single-transaction --quick \
  --routines --triggers --events --hex-blob --no-tablespaces --set-gtid-purged=OFF \
  > sakila_backup.sql
echo $?
ls -lh sakila_backup.sql
tail -n 3 sakila_backup.sql

sed -i -E 's/DEFINER=`[^`]+`@`[^`]+`//g' sakila_backup.sql

time aws s3 cp sakila_backup.sql "s3://$S3_BUCKET/backups/sakila_backup.sql"
aws s3 ls "s3://$S3_BUCKET/backups/"
