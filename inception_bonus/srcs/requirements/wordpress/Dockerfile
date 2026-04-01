# wordpress/Dockerfile

FROM debian:bookworm

# Install PHP 8.2 and the PHP-MySQL extension so WordPress can talk to MariaDB.
# Also install curl/wget to download tools, and mariadb-client for the 'mysqladmin ping' command.
RUN apt-get update -y && apt-get install -y --no-install-recommends \
    ca-certificates \
    php8.2-fpm \
    php8.2-mysql \
    php8.2-redis \
    curl \
    wget \
    mariadb-client


# CRITICAL: By default, PHP-FPM listens on a Unix Socket file. NGINX cannot read this file
# because it is in a different container. We use sed to change the configuration
# to listen on a TCP port (9000) over the network instead.
RUN mkdir -p /run/php && \
    sed -i 's/listen = \/run\/php\/php8.2-fpm.sock/listen = 9000/g' /etc/php/8.2/fpm/pool.d/www.conf

# Download wp-cli
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

COPY ./tools/wp_config.sh /usr/local/bin/wp_config.sh
RUN chmod +x /usr/local/bin/wp_config.sh

# create web directory and set it as working dir
RUN mkdir -p /var/www/html
WORKDIR /var/www/html

EXPOSE 9000
ENTRYPOINT ["/usr/local/bin/wp_config.sh"]
