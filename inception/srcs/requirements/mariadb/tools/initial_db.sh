#!/bin/bash

# Check if the wordpress database directory exists. If it does not, run the setup.
if [ ! -d "/var/lib/mysql/${DB_NAME}" ]; then
    
    # Start the MariaDB service in the background
    mysqld_safe &

    # Wait for MariaDB to be ready
	max_retries=15
	counter=0
    until mysqladmin ping >/dev/null 2>&1  || [ $counter -eq $max_retries ] ; do
        echo -n "."; sleep 1
		counter=$((counter+1))
    done

    # Read secrets from files
    DB_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)
    DB_PASSWORD=$(cat /run/secrets/db_password)

    # Run SQL commands to set up the database and users
    mysql -u root <<EOF
    ALTER USER 'root'@'localhost' IDENTIFIED BY '${DB_ROOT_PASSWORD}';
    CREATE DATABASE IF NOT EXISTS ${DB_NAME};
    CREATE USER IF NOT EXISTS '${DB_USER}'@'%' IDENTIFIED BY '${DB_PASSWORD}';
    GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'%';
    FLUSH PRIVILEGES;
EOF

    # Cleanly shut down the background server using the NEW root password
    mysqladmin -u root -p"${DB_ROOT_PASSWORD}" shutdown

    # Give it a second to shut down completely
    sleep 2
fi

# Execute the main MariaDB process in the foreground
exec mysqld_safe
