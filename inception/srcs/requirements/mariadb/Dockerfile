#penultimate stable version of Debian
FROM debian:bookworm

# install MariaDB and procps (which provides tools like 'kill' and 'ps')
RUN apt-get update -y && apt-get install -y mariadb-server procps

# IMPORTANT: By default, MariaDB only listens to connections from "localhost" (127.0.0.1).
# Since WordPress is in a DIFFERENT container, we must use sed to change the config
# so MariaDB listens on all network interfaces (0.0.0.0).
RUN sed -i 's/bind-address            = 127.0.0.1/bind-address            = 0.0.0.0/g' /etc/mysql/mariadb.conf.d/50-server.cnf

# Copy our initialization script into the container
COPY ./tools/initial_db.sh /usr/local/bin/initial_db.sh
RUN chmod +x /usr/local/bin/initial_db.sh

# Document that this container listens on port 3306 (the default MySQL port)
EXPOSE 3306

# The script that runs when the container starts
ENTRYPOINT ["/usr/local/bin/initial_db.sh"]
