#!/bin/bash

# Start MariaDB temporarily for initialization
service mariadb start

# Wait for MariaDB socket to be ready
for i in $(seq 1 30); do
    if [ -S /run/mysqld/mysqld.sock ]; then
        sleep 2
        break
    fi
    sleep 1
done

DB_PASSWORD=$(cat /run/secrets/db_password)
DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

# Create database and user with password (root has no password on fresh install via unix_socket)
mysql -u root <<EOF
CREATE DATABASE IF NOT EXISTS ${SQL_DATABASE};
CREATE USER IF NOT EXISTS '${SQL_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON ${SQL_DATABASE}.* TO '${SQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

# Shutdown the temporary instance
mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown

# Start MariaDB in foreground as PID 1
exec mysqld_safe
