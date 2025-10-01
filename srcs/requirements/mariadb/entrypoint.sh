#!/bin/bash
set -e

DB_PASS=$(cat /run/secrets/db_pass)
DB_ROOT=$(cat /run/secrets/db_root)

echo "Starting MariaDB initialization..."

# Initialize database directory if missing
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initializing database..."
    mariadb-install-db --user=mysql --datadir=/var/lib/mysql
    echo "Database initialized."

    echo "Starting MariaDB temporarily..."
    mariadbd --user=mysql --skip-networking &
    pid="$!"

    # Wait until MariaDB is ready
    for i in {1..30}; do
        if mysqladmin ping --silent >/dev/null 2>&1; then break; fi
        echo "Waiting for MariaDB... ($i/30)"
        sleep 2
    done

    echo "Configuring database..."
    mysql -uroot <<-EOSQL
        ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT}';
        CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
        CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASS}';
        GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'%';
        DELETE FROM mysql.user WHERE User='';
        DROP DATABASE IF EXISTS test;
        FLUSH PRIVILEGES;
EOSQL


    echo "Stopping temporary MariaDB..."
    mysqladmin -uroot -p"${DB_ROOT}" shutdown
    wait "$pid"
else
    echo "Database already initialized, skipping setup."
fi

echo "Starting MariaDB in normal mode..."
exec "$@"

