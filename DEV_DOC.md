# Developer Documentation — Inception

This document provides developers with the information needed to set up, build, manage, and inspect the **Inception** infrastructure. It is intended for anyone who wants to understand the project structure, rebuild the environment, or debug the running services.

---

## 1. Project Directory Structure

```text
inception/
├── Makefile
└── srcs/
    ├── .env                # (Must be created by the developer)
    ├── docker-compose.yml
    └── requirements/
        ├── mariadb/
        │   ├── Dockerfile
        │   ├── conf/my.cnf
        │   └── tools/setup.sh
        ├── nginx/
        │   ├── Dockerfile
        │   └── conf/default.conf
        └── wordpress/
            ├── Dockerfile
            ├── conf/www.conf
            └── tools/setup.sh
```

---

## 2. Setting Up the Environment from Scratch

### Prerequisites

Before building the project, make sure your Debian/Ubuntu virtual machine has:

* Docker Engine with Docker Compose v2
* GNU Make
* `sudo` (or root privileges) to edit `/etc/hosts` and create the required data directories

### Step 1: Configure the Local Domain

The project uses a custom local domain that must resolve to your machine.

Replace `<your_login>` with your own intra login:

```bash
echo "127.0.0.1 <your_login>.42.fr" | sudo tee -a /etc/hosts
```

Verify that the domain resolves correctly:

```bash
ping -c 1 <your_login>.42.fr
```

### Step 2: Create the `.env` File

The infrastructure reads its configuration from `srcs/.env`.

Create the file and provide your own values:

```text
# Domain Configuration
DOMAIN_NAME=<your_login>.42.fr

# MariaDB Configuration
MYSQL_DATABASE=wordpress
MYSQL_USER=wp_user
MYSQL_PASSWORD=your_secure_password
MYSQL_ROOT_PASSWORD=your_secure_root_password

# WordPress Configuration
WP_TITLE=Inception_Site
WP_ADMIN_USER=admin_user
WP_ADMIN_PASSWORD=admin_secure_password
WP_ADMIN_EMAIL=admin@student.1337.ma

# WordPress Secondary User
WP_USER=regular_user
WP_USER_EMAIL=user@student.1337.ma
WP_USER_PASSWORD=user_secure_password
```

---

## 3. Building and Launching the Project

The project is managed through the root **Makefile**, which executes Docker Compose commands using `srcs/docker-compose.yml`.

### Build and Start

```bash
make
# or
make up
```

This command:

1. Creates the required host directories inside `$HOME/data/`.
2. Builds every image from its custom Dockerfile based on **Debian 12**.
3. Starts the Docker containers defined in `docker-compose.yml`.
4. Creates the internal Docker network so the containers can communicate with each other.

---

## 4. Managing the Infrastructure

### Makefile Commands

| Command            | Action        | Description                                                             |
| ------------------ | ------------- | ----------------------------------------------------------------------- |
| `make` / `make up` | Build & Start | Creates data directories, builds images, and starts the infrastructure. |
| `make down`        | Stop & Remove | Stops containers and removes containers and networks.                   |
| `make start`       | Start         | Starts previously stopped containers.                                   |
| `make stop`        | Stop          | Stops running containers without removing them.                         |
| `make status`      | Status        | Displays running containers and available images.                       |
| `make restart`     | Restart       | Restarts the complete infrastructure.                                   |
| `make clean`       | Clean         | Stops containers and removes the generated Docker images.               |

---

## 5. Useful Debugging Commands

### View Container Logs

Use logs to verify that a service started correctly or to diagnose runtime errors.

```bash
docker logs -f nginx

docker logs -f wordpress

docker logs -f mariadb
```

### Open a Shell Inside a Container

This is useful for inspecting configuration files or testing commands inside a running container.

```bash
docker exec -it wordpress bash

docker exec -it mariadb bash
```

### Inspect the Docker Network

Display the containers connected to `inception_net` and their internal IP addresses.

```bash
docker network inspect inception_net
```

---

## 6. Data Persistence

Persistent data is stored on the host machine under:

```text
$HOME/data/
├── mariadb/
└── wordpress/
```

The Docker volumes are configured to use these directories, allowing the WordPress files and MariaDB database to remain available even after containers are removed or rebuilt.

Because the data is stored outside the containers:

* `make down` does **not** remove your website or database.
* Rebuilding the images does **not** delete existing data.
* The project can be restarted without reinstalling WordPress.

`make fclean` removes the stack containers, images and named volume definitions. The bind-mounted files in `$HOME/data` remain on disk. `make re` recreates the stack using those files. Back up both directories before making any manual changes.

---

## 7. Verifying the Infrastructure

After running `make`, you can verify that everything is working correctly:

* `docker ps` shows the **nginx**, **wordpress**, and **mariadb** containers running.
* Opening `https://<your_login>.42.fr` displays the WordPress website.
* `docker compose -f srcs/docker-compose.yml ps` shows the three services and their published ports.
* WordPress successfully connects to the MariaDB database.
* Website and database data remain available after running `make down` followed by `make`.
