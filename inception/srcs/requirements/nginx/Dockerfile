# nginx/Dockerfile

FROM debian:bookworm

# we install nginx and openssl to generate the certificate
RUN apt-get update -y && apt-get install -y --no-install-recommends nginx openssl

# Create directories for SSL certs
RUN mkdir -p /etc/ssl/private /etc/ssl/certs

# Generate a self-signed SSL certificate using openssl.
# -nodes: No password required for the key (so NGINX can start automatically)
# -days 365: Valid for a year
# -subj: Sets the certificate information automatically (C=Country, O=Organization, CN=Common Name/Domain)
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/ssl/private/inception.key \
    -out /etc/ssl/certs/inception.crt \
    -subj "/C=CH/ST=Vaud/L=Renens/O=42/CN=lorey.42.fr"

# we copy the nginx conf in the right place
COPY ./conf/default.conf /etc/nginx/sites-available/default
RUN rm -f /etc/nginx/sites-enabled/default && \
    ln -s /etc/nginx/sites-available/default /etc/nginx/sites-enabled/default

# start nginx in the foreground
CMD ["nginx", "-g", "daemon off;"]
