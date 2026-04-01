FROM debian:bookworm

RUN apt-get update -y && apt-get install -y wget php8.2 php8.2-mysql

RUN mkdir -p /var/www/html
WORKDIR /var/www/html

# Download adminer and run it using PHP's built-in web server
RUN wget https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.php -O index.php

EXPOSE 8080

CMD ["php", "-S", "0.0.0.0:8080"]
