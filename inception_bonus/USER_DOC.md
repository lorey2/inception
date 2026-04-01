# User & Administrator Documentation

Welcome to the Inception project. This document provides a simple guide for end-users and administrators on how to manage and interact with the provided web infrastructure.

## 1. Provided Services
This infrastructure automatically sets up and runs a complete web environment using Docker containers. The stack includes:
* **NGINX:** A web server that acts as the only entry point to the system. It handles all web traffic securely over HTTPS.
* **WordPress:** A popular Content Management System (CMS) where you can build and manage your website. It runs on PHP 8.2.
* **MariaDB:** A secure database system that stores all of your website's data, posts, and user accounts.

## 2. How to Start and Stop the Project
The project is managed using a simple `Makefile` located at the root of the repository. Open your terminal in the project folder and use the following commands:

* **To Start the Project:**
  make
  *(This will build the environment and start all services in the background.)*

* **To Stop the Project:**
  make down
  *(This safely stops the services without deleting your website data.)*

## 3. Accessing the Website and Administration Panel
Once the project is running, you can access the website through your web browser. 
*(Note: Because the site uses a self-signed security certificate, your browser will show a "Warning: Potential Security Risk". You can safely click "Advanced" and "Accept the Risk and Continue".)*

* **Main Website:** Go to https://lorey.42.fr
* **Administration Panel:** Go to https://lorey.42.fr/wp-admin

## 4. Locating and Managing Credentials
For security reasons, passwords and sensitive information are not stored in the code. They are stored in text files inside the `secrets/` directory at the root of the project. 

To manage or view the credentials, look at these files:
* `secrets/credentials.txt`: Contains the WordPress Admin username and password (Format: `username:password`). Use these to log in to the `wp-admin` panel.
* `secrets/author_password.txt`: Contains the password for the secondary WordPress user.
* `secrets/db_root_password.txt`: The master password for the database administrator.
* `secrets/db_password.txt`: The password the WordPress site uses to talk to the database.

*Warning: Never share these files or commit them to a public repository.*

## 5. Checking that Services are Running Correctly
To verify that the infrastructure is running smoothly, open your terminal and type:
docker ps

You should see a list of three containers: `nginx`, `wordpress`, and `mariadb`. Look at the **"STATUS"** column; it should say "Up" for all three.
