# Inception - Bonus Features

This document outlines the additional services implemented as part of the bonus requirements for the Inception project. All bonus services adhere strictly to the project rules, including being built from scratch using `debian:bookworm` without relying on pre-built application images like `redis:latest` or `adminer:latest`.

## Overview of Bonus Services

### 1. Redis Cache
A Redis container was added to handle object caching for the WordPress website. This significantly improves the performance of the CMS by storing frequently accessed database queries in memory.
* **Integration:** WordPress is configured via a Bash script and WP-CLI during startup to automatically connect to Redis and enable the `redis-cache` plugin.
* **Network:** Communicates with the WordPress container securely over the internal `inception` Docker network.

### 2. FTP Server
A `vsftpd` (Very Secure FTP Daemon) server is configured to provide direct file access to the WordPress persistent volume (`/var/www/html`).
* **Access:** Restricted to local users with a dedicated FTP account. Anonymous logins are disabled.
* **Ports:** Uses port `21` for the command channel and ports `40000-40005` for passive mode data transfers.

### 3. Static Website
A lightweight static showcase website (resume/portfolio) is served independently of the main NGINX and WordPress stack.
* **Technology:** Served using Python 3's built-in `http.server` module, strictly adhering to the requirement that PHP cannot be used for this specific bonus.
* **Content:** A simple, standalone HTML page.

### 4. Adminer
Adminer is a lightweight database management tool contained in a single PHP file. It provides a graphical user interface to manage the MariaDB database directly from the browser.
* **Technology:** Served using PHP 8.2's built-in web server.
* **Network:** Connects to the MariaDB container via the internal Docker network.

### 5. Custom Service: FileBrowser
For the "service of your choice" bonus, **FileBrowser** was selected. 
* **Defense Justification:** To complement the command-line FTP server, a web-based GUI was needed to easily upload, edit, and manage WordPress themes and plugins visually directly from the browser. FileBrowser provides a lightweight, instant file manager that interfaces directly with the WordPress persistent volume (`wp_files`), making debugging and file management much more straightforward.

---

## Access and Credentials Quick Reference

Once the infrastructure is up (`make re`), you can access your bonus services using the following endpoints:

| Service | URL / Command | Connection Details |
| :--- | :--- | :--- |
| **FTP Server** | `ftp localhost` (Port 21) | **User:** `lorey`<br> **Pass:** `secretftp123` |
| **Static Website** | `http://localhost:8000` | *No authentication required* |
| **Adminer** | `http://localhost:8080` | **System:** `MySQL`<br>**Server:** `mariadb`<br>**User:** `lorey` (or `root`)<br>**DB:** `wordpress` |
| **FileBrowser** | `http://localhost:8081` | *No authentication required* |

> **Note on Adminer:** When logging into Adminer, ensure you use `mariadb` as the Server name, not `localhost`, as Adminer needs to resolve the database container over the Docker network.
