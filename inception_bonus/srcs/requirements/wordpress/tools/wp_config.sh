#!/bin/bash

# Wait until MariaDB is reachable
max_retries=15
counter=0
until mysqladmin ping -h mariadb --silent || [ $counter -eq $max_retries ]; do
    echo "Waiting for MariaDB..."
    sleep 2
	counter=$((counter+1))
done

# Set up WordPress if it's not already installed
if [ ! -f "wp-config.php" ]; then
    # Read secrets securely from the container's memory (/run/secrets)
    DB_PASSWORD=$(cat /run/secrets/db_password)
    ADMIN_CREDS=$(cat /run/secrets/credentials)
    ADMIN_USER=$(echo ${ADMIN_CREDS} | cut -d ':' -f 1)
    ADMIN_PASSWORD=$(echo ${ADMIN_CREDS} | cut -d ':' -f 2)
    AUTHOR_PASSWORD=$(cat /run/secrets/author_password)

    # Download WordPress
    wp core download --allow-root

    # Create wp-config.php
    wp config create --allow-root \
        --dbname=${DB_NAME} \
        --dbuser=${DB_USER} \
        --dbpass=${DB_PASSWORD} \
        --dbhost=mariadb

    # Install WordPress
    wp core install --allow-root \
        --url=${DOMAIN_NAME} \
        --title="Inception" \
        --admin_user=${ADMIN_USER} \
        --admin_password=${ADMIN_PASSWORD} \
        --admin_email="${ADMIN_USER}@student.42.fr"


	# --- NEW REDIS CONFIGURATION ---
    wp config set WP_REDIS_HOST redis --allow-root
    wp config set WP_REDIS_PORT 6379 --raw --allow-root
    wp config set WP_CACHE true --raw --allow-root
    wp plugin install redis-cache --activate --allow-root
    wp redis enable --allow-root
    # -------------------------------

    # Create the second user safely without hardcoding the password!
    wp user create author_user author@student.42.fr --user_pass=${AUTHOR_PASSWORD} --role=author --allow-root
fi

# start PHP FastCGI so we can serve php files
exec php-fpm8.2 -F
