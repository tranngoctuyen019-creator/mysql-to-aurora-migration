#!/usr/bin/env bash
AURORA_HOST="migration-aurora-cluster.cluster-cdyu2a4s853j.us-east-1.rds.amazonaws.com"

cd ~/migration
mysql --ssl-mode=REQUIRED -h "$AURORA_HOST" -u admin -p -t < row_count.sql | tee ketqua/aurora_count.txt
diff ketqua/source_count.txt ketqua/aurora_count.txt && echo "KHOP 100%"
