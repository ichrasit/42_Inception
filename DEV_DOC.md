🛠️ Developer & System Architecture Documentation

Welcome to the technical documentation for the Inception project. This guide is intended for developers, DevOps engineers, and system maintainers who need to understand the underlying infrastructure, deployment lifecycle, and debugging procedures of this microservices stack.

1. Architectural Overview

This project strictly implements a "One Process Per Container" architecture using Docker and Docker Compose. We bypass pre-configured images in favor of building our environments from lightweight bases (Debian/Alpine).

Core Principles

PID 1 Compliance: Every entrypoint script (setup.sh) utilizes the exec command to hand over the process execution to the main service (e.g., exec nginx -g 'daemon off;'). This ensures Docker correctly tracks the process lifecycle and handles SIGTERM signals for graceful shutdowns.

Network Isolation: All services are connected to a custom Docker bridge network named inception_network. No ports are exposed to the host machine except for NGINX on port 443.

In-Memory Secrets: Environment variables are used to inject sensitive data at runtime, avoiding hardcoded passwords within the Dockerfiles.

2. Environment Prerequisites & Initialization

Before building the infrastructure, the host machine must be properly configured:

Step 1: DNS Routing

To ensure NGINX correctly routes traffic to the domain, you must map the local loopback address to the project's domain name.
Append the following line to your /etc/hosts file:

127.0.0.1    muhaoz.42.fr


Step 2: Environment Variables (.env)

Create a .env file inside the srcs/ directory. This file acts as the central truth for all credentials.
Required Keys:

DOMAIN_NAME=muhaoz.42.fr

SQL_DATABASE, SQL_USER, SQL_PASSWORD, SQL_ROOT_PASSWORD

WP_TITLE, WP_ADMIN_USER, WP_ADMIN_PASSWORD, WP_ADMIN_EMAIL

WP_USER, WP_USER_PASSWORD, WP_USER_EMAIL

3. Deployment Lifecycle (Makefile Orchestration)

The entire build and deployment process is abstracted via the Makefile located in the root directory.

Command

Action Performed

make

1. Creates host directories (/home/muhaoz/data/...).



2. Builds Docker images from custom Dockerfiles.



3. Boots all containers in detached mode (-d).

make down

Stops and removes the containers and the default network. Volumes remain intact.

make clean

Stops the stack and executes docker system prune -a -f to clean up dangling images and unused networks.

make fclean

Executes clean, removes named volumes, and uses sudo rm -rf to permanently wipe the persistent data directories on the host.

make re

Executes fclean followed by make for a completely fresh deployment.

4. Persistent Storage (Volumes)

To achieve statefulness in a stateless container environment, we utilize Docker Named Volumes mapped to specific host directories.

Database Storage: Bound to /home/muhaoz/data/mariadb. Maps internally to /var/lib/mysql.

Application Storage: Bound to /home/muhaoz/data/wordpress. Maps internally to /var/www/wordpress.

Developer Note regarding Permissions: The WordPress setup.sh script actively modifies the ownership of the web root (chown -R www-data:www-data) during the initialization phase to prevent NGINX 403 Forbidden errors and allow seamless media uploads.

5. Debugging & Maintenance Toolkit

When troubleshooting the stack, the following Docker CLI commands are essential:

Real-Time Log Inspection:
Use this to trace initialization errors in PHP-FPM or MariaDB startup failures.

docker logs -f <container_name>


Interactive Shell Access:
To inject a bash session into a running container for live file inspection or manual query execution:

docker exec -it <container_name> /bin/bash


Network Diagnostics:
To verify IP assignments and ensure containers are correctly attached to the isolated bridge:

docker network inspect srcs_inception_network


Database Connection Testing (From within WordPress container):

mariadb -h mariadb -u $SQL_USER -p$SQL_PASSWORD $SQL_DATABASE
