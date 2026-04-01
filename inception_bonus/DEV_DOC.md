# Developer Documentation

This document outlines the technical architecture of the Inception project. It is intended for developers who need to set up, build, debug, and understand the underlying infrastructure.

## 1. Setting up the Environment from Scratch

### Prerequisites
* A Linux host machine (or VM) with **Docker** and **Docker Compose** installed.
* `make` utility installed.

### Host Configuration
The project requires a specific domain name to route locally. You must edit your host machine's `/etc/hosts` file:
sudo nano /etc/hosts

Add the following line to map the domain to your local loopback address:
127.0.0.1  lorey.42.fr

### Configuration and Secrets
Before building the project, ensure the following configuration files and secrets exist at the root level:

1. **Environment Variables:**
   Create a `.env` file inside the `srcs/` directory (`srcs/.env`):
   DOMAIN_NAME=lorey.42.fr
   DB_NAME=wordpress
   DB_USER=lorey

2. **Docker Secrets:**
   Create a `secrets/` directory at the root of the repository and populate it with the required password files:
   * `secrets/db_root_password.txt`
   * `secrets/db_password.txt`
   * `secrets/credentials.txt` (Format: `admin_user:admin_password`)
   * `secrets/author_password.txt`

## 2. Building and Launching the Project
The infrastructure is orchestrated via Docker Compose and wrapped in a `Makefile` for convenience.

* **`make` or `make all`**: 
  Creates the local host directories for persistent volumes (`~/data/...`) and runs `docker-compose -f srcs/docker-compose.yml up --build -d`. This builds the custom Debian Bookworm images and starts the containers in detached mode.
* **`make down`**: 
  Runs `docker-compose down`. Stops and removes the containers and networks, but leaves volumes intact.
* **`make clean`**: 
  A full teardown. Runs `docker-compose down -v --rmi all` and removes the local `~/data` directories via `rm -rf`. **This will destroy all persistent data.**
* **`make re`**: 
  Executes `clean` followed by `all`.

## 3. Container and Volume Management Commands
Useful Docker commands for debugging and administration:

* **View running containers:** docker ps
* **Check service logs:** docker logs nginx
  docker logs wordpress
  docker logs mariadb
* **Enter a running container:**
  docker exec -it wordpress bash
* **List Docker volumes:** docker volume ls
* **Inspect network configurations:** docker network inspect inception_network

## 4. Data Storage and Persistence
This project relies on Docker Named Volumes to achieve data persistence, ensuring that database records and website files survive container restarts and rebuilds.

However, to comply with strict project rules, these named volumes do not use Docker's default internal storage. Instead, they use the `local` driver with the `bind` option in `docker-compose.yml` to force the data to be stored in specific directories on the host machine:

* **WordPress Files:** Stored physically at `/home/lorey/data/wordpress` on the host, mounted to `/var/www/html` inside the NGINX and WordPress containers.
* **Database Records:** Stored physically at `/home/lorey/data/mariadb` on the host, mounted to `/var/lib/mysql` inside the MariaDB container.

Because the data is bound to the host filesystem, destroying the containers (`make down`) will not result in data loss.
