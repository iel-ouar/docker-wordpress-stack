# User Documentation — Inception

This document provides a simple guide for users and administrators on how to use, manage, and verify the Inception web infrastructure.

---

## 1. Provided Services

When the project is running, it provides a complete and secure web stack composed of three services:

* **NGINX:** The web server that serves the website and accepts only secure HTTPS connections.
* **WordPress:** A fully installed content management system where you can create pages, publish posts, and manage users.
* **MariaDB:** The database server that stores the website content, user accounts, and configuration.

---

## 2. Starting and Stopping the Project

Run the following commands from the root directory of the project.

### Start the Infrastructure

```bash
make up
```

This command builds the Docker images (if needed) and starts the complete infrastructure in the background.

### Stop the Infrastructure

```bash
make down
```

This stops all running containers without deleting your website or database data.

---

## 3. Data Persistence

The project stores the WordPress files and MariaDB database outside the containers using Docker volumes.

Because of this:

* Running `make down` does **not** delete your website.
* Your posts, users, and database remain available after restarting the project.
* Rebuilding the containers does not remove your saved data.

---

## 4. Accessing the Website

Before opening the website, make sure your `/etc/hosts` file contains:

```text
127.0.0.1 iel-ouar.42.fr
```

### Open the Website

Visit:

```text
https://iel-ouar.42.fr
```

Because the project uses a **self-signed certificate**, your browser may display a security warning. This is expected during local development, and you can safely continue to the website.

### WordPress Administration

To access the WordPress administration panel, open:

```text
https://iel-ouar.42.fr/wp-admin
```

Log in using the administrator account defined in your `srcs/.env` file.

---

## 5. Managing Credentials

All project credentials are stored in a single configuration file:

```text
srcs/.env
```

This file contains:

* Database credentials (`MYSQL_USER`, `MYSQL_PASSWORD`, `MYSQL_ROOT_PASSWORD`)
* WordPress administrator account (`WP_ADMIN_USER`, `WP_ADMIN_PASSWORD`)
* WordPress secondary user (`WP_USER`, `WP_USER_PASSWORD`)
* Domain configuration (`DOMAIN_NAME`)

If you want to use different usernames or passwords, edit the `.env` file before launching the project.

---

## 6. Checking the Infrastructure

To verify that all services are running correctly, execute:

```bash
make status
```

You should see the following containers running:

* `nginx`
* `wordpress`
* `mariadb`

Their status should be **Up**, indicating that the infrastructure is running correctly.

You can also verify the project by opening:

```text
https://iel-ouar.42.fr
```

If the website loads successfully, the NGINX, WordPress, and MariaDB services are communicating correctly.
