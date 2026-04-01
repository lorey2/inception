FROM debian:bookworm

# Install curl to download the binary
RUN apt-get update -y && apt-get install -y curl

# Download and install the pre-compiled FileBrowser binary
RUN curl -fsSL https://raw.githubusercontent.com/filebrowser/get/master/get.sh | bash

EXPOSE 8081

# Run FileBrowser in the foreground.
# -a 0.0.0.0: Listen on all network interfaces
# -p 8081: Use port 8081
# -r /var/www/html: Set the root directory to the WordPress files
# --noauth: Disables the login screen (safe for our isolated local Docker network)
CMD ["filebrowser", "-a", "0.0.0.0", "-p", "8081", "-r", "/var/www/html", "--noauth"]
