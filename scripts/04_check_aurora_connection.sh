#!/usr/bin/env bash
AURORA_HOST="migration-aurora-cluster.cluster-cdyu2a4s853j.us-east-1.rds.amazonaws.com"

getent ahostsv4 "$AURORA_HOST"
nc -zv -w 5 "$AURORA_HOST" 3306
mysql --ssl-mode=REQUIRED -h "$AURORA_HOST" -u admin -p \
  -e "SELECT VERSION(); SHOW DATABASES; SELECT CURRENT_USER();"
