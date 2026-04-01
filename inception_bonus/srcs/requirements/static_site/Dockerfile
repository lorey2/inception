FROM debian:bookworm

# Using Python's built-in HTTP server to strictly avoid PHP
RUN apt-get update -y && apt-get install -y python3

RUN mkdir -p /var/www/static
COPY ./conf/index.html /var/www/static/index.html

WORKDIR /var/www/static

EXPOSE 8000

CMD ["python3", "-m", "http.server", "8000"]
