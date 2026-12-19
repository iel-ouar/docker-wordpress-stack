#!/bin/bash

set -e

mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld

# Start MariaDB temporarily
mariadbd --user=mysql &
PID=$!

# Wait until MariaDB is ready
until mariadb-admin ping --silent; do
    sleep 1
done

# Initialize our database and user only once
if [ ! -d "/var/lib/mysql/${MYSQL_DATABASE}" ]; then

    mariadb <<EOF
CREATE DATABASE IF NOT EXISTS ${MYSQL_DATABASE};
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON ${MYSQL_DATABASE}.* TO '${MYSQL_USER}'@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

fi

# Stop the temporary MariaDB
mariadb-admin -u root -p"${MYSQL_ROOT_PASSWORD}" shutdown

# Wait for the temporary process to finish
wait $PID

# Start MariaDB normally
exec mariadbd --user=mysql