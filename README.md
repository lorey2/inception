*This project has been created as part of the 42 curriculum by lorey.*

## Description

**Inception** is a System Administration project that aims to broaden your knowledge of system administration by using Docker. The goal is to set up a small, strictly defined infrastructure composed of different services running in independent containers, orchestrated by Docker Compose.

This infrastructure hosts a WordPress website, served by an NGINX web server, and supported by a MariaDB database. 

### Main Design Choices & Sources Included
Every service in this project is built from scratch using custom `Dockerfiles`. Pulling ready-made images (like `nginx:latest` or `wordpress:latest`) is strictly forbidden. 
* **Base OS:** All containers are built using **Debian 12 (Bookworm)**, the penultimate stable version of Debian, to ensure an up-to-date and secure base environment.
* **PID 1 Compliance:** Daemons like NGINX, PHP-FPM, and MariaDB are explicitly configured to run in the foreground (`daemon off;`, `-F`, `exec mysqld_safe`). This ensures Docker can correctly monitor the processes and gracefully shut them down using standard signals, avoiding hacky loop scripts.
* **Single Entrypoint:** The infrastructure is completely isolated. Only NGINX exposes a port to the host (port 443) over HTTPS using TLSv1.2/TLSv1.3 protocols.
* **Automated Setup:** WordPress and MariaDB are automatically configured upon startup using Bash scripts (`wp_config.sh` and `initial_db.sh`) and the WP-CLI tool.

### Technical Comparisons

As part of the project requirements, here is an analysis of the core technologies and concepts used:

**Virtual Machines vs Docker**
* **Virtual Machines (VMs)** virtualize the hardware. Each VM runs a full, independent Guest Operating System with its own kernel, making them heavy, resource-intensive, and slower to start.
* **Docker** virtualizes the Operating System. Containers share the Host OS kernel but run in isolated user spaces. This makes Docker lightweight, fast, and highly efficient compared to VMs, while still providing strong process isolation.

**Secrets vs Environment Variables**
* **Environment Variables** are easily accessible by any process within the container and can often be leaked in logs, crash reports, or by running `docker inspect`. They are suitable for non-sensitive configuration (like `DOMAIN_NAME`).
* **Docker Secrets** provide a secure mechanism to manage sensitive data. Secrets are not passed as environment variables but are mounted securely into the container's temporary memory file system (e.g., `/run/secrets/`). We use secrets in this project to handle all database passwords and WordPress administrator credentials safely.

**Docker Network vs Host Network**
* **Host Network** removes network isolation. A container using the host network shares the host's IP address and network stack directly, which can lead to port conflicts and security vulnerabilities.
* **Docker Network (Bridge)** creates an isolated, internal network for containers. In this project, our custom `inception` network allows `nginx`, `wordpress`, and `mariadb` to communicate securely using Docker's internal DNS (resolving container names to IP addresses). Only explicitly published ports (443 on NGINX) are accessible from the outside.

**Docker Volumes vs Bind Mounts**
* **Bind Mounts** tie a directory or file on the host machine directly to a path inside the container. They rely heavily on the host machine's specific directory structure and file system permissions.
* **Docker Volumes** are managed entirely by Docker and stored in a Docker-controlled directory. They are easier to back up, migrate, and manage. In this project, we use named volumes with the `local` driver and specific `device` options to force Docker to store the persistent database and website files safely in `/home/lorey/data`.

---

## Instructions

### Prerequisites
Before running the infrastructure, ensure you have `docker`, `docker-compose`, and `make` installed on your machine.
You must also configure your local host resolution so that your domain name points to your local machine.
1. Open your hosts file: `sudo nano /etc/hosts`
2. Add the following line: `127.0.0.1  lorey.42.fr`

### Compilation and Execution
The project is managed entirely via a `Makefile`.

* **To build and start the infrastructure:**
  ```bash
  make
  # or
  make all

  ## Resources

* **Docker Documentation:** [https://docs.docker.com/](https://docs.docker.com/)
* **NGINX Official Documentation:** [https://nginx.org/en/docs/](https://nginx.org/en/docs/)
* **MariaDB Knowledge Base:** [https://mariadb.com/kb/en/](https://mariadb.com/kb/en/)
* **WordPress CLI:** [https://wp-cli.org/](https://wp-cli.org/)

**AI Usage:**
Artificial Intelligence (LLMs) was used during this project strictly as a learning assistant and debugging tool. Specifically, it was used to help explain the differences between Docker named volumes and bind mounts, to troubleshoot syntax errors in the NGINX configuration block, and to assist in formatting the Markdown documentation for readability. The core logic, architecture, and Dockerfiles were written manually.
