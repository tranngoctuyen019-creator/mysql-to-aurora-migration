#!/usr/bin/env bash
S3_BUCKET="migration-s3-767397912281"
AURORA_HOST="migration-aurora-cluster.cluster-cdyu2a4s853j.us-east-1.rds.amazonaws.com"

cd ~/migration/backups
aws s3 cp "s3://$S3_BUCKET/backups/sakila_backup.sql" restore_sakila.sql
time mysql --ssl-mode=REQUIRED -h "$AURORA_HOST" -u admin -p < restore_sakila.sql
echo $?
mysql --ssl-mode=REQUIRED -h "$AURORA_HOST" -u admin -p -e "SHOW DATABASES; SHOW FULL TABLES FROM sakila;"
