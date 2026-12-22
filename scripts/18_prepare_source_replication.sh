#!/usr/bin/env bash
source "$(dirname "$0")/config.sh"
LOG_FILE="$LOG_DIR/prepare_replication_$TS.log"
CNF="/etc/mysql/mysql.conf.d/zz-replication.cnf"

log "Bật binlog ROW và cho MySQL nghe trên IP private"
sudo tee "$CNF" > /dev/null <<'CONF'
[mysqld]
bind-address = 0.0.0.0
server-id = 1
log_bin = binlog
binlog_format = ROW
binlog_expire_logs_seconds = 604800
CONF
sudo systemctl restart mysql
sudo ss -tlnp | grep ':3306 ' | tee -a "$LOG_FILE"
sudo mysql -e "SELECT @@server_id, @@log_bin, @@binlog_format, @@bind_address;" | tee -a "$LOG_FILE"

read -rsp "Đặt mật khẩu cho user $REPL_USER: " REPL_PASS; echo
[ -n "$REPL_PASS" ] || die "Mật khẩu rỗng"
sudo mysql <<SQL
CREATE USER IF NOT EXISTS '$REPL_USER'@'10.0.%' IDENTIFIED WITH mysql_native_password BY '$REPL_PASS';
ALTER USER '$REPL_USER'@'10.0.%' IDENTIFIED WITH mysql_native_password BY '$REPL_PASS';
GRANT REPLICATION SLAVE, REPLICATION CLIENT ON *.* TO '$REPL_USER'@'10.0.%';
FLUSH PRIVILEGES;
SQL
sudo mysql -e "SELECT user, host, plugin FROM mysql.user WHERE user IN ('root', 'migrator', '$REPL_USER'); SHOW MASTER STATUS;" | tee -a "$LOG_FILE"
log "IP private của EC2 nguồn: $(hostname -I | awk '{print $1}')"
log "Chuẩn bị nguồn cho replication xong"
