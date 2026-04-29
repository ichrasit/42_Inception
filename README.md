*This project has been created as part of the 42 curriculum by muhaoz.*

# 🌐 Inception: Microservices & Infrastructure Architecture

## 📋 Executive Summary
Inception is an advanced System Administration and DevOps project designed to explore the depths of containerization, infrastructure orchestration, and secure networking. The primary objective is to deploy a robust, highly available, and secure LEMP-like web infrastructure using Docker and Docker Compose. Every service runs within its own isolated container, ensuring modularity and adherence to modern microservices architecture principles.

This infrastructure is built entirely from scratch using lightweight Alpine/Debian base images, custom Dockerfiles, and automated bash provisioning scripts, strictly avoiding pre-configured out-of-the-box solutions.

## 🏗️ Architectural Design Choices & Technical Analysis

To meet enterprise-grade security and performance requirements, the following architectural choices were made and critically evaluated:

### 1. Virtual Machines vs. Containerization (Docker)
*   **Virtual Machines (VMs):** VMs operate by virtualizing the underlying hardware via a hypervisor. Each VM requires a full Guest Operating System, leading to significant overhead in memory, CPU usage, and boot times.
*   **Docker:** Docker virtualizes the Operating System layer. Containers share the host machine's kernel but maintain isolated user spaces. This results in minimal resource consumption, rapid deployment (booting in milliseconds), and guaranteed consistency across different environments. In this project, Docker ensures our NGINX, WordPress, and MariaDB environments are strictly isolated yet lightweight.

### 2. Environment Variables vs. Docker Secrets
*   **Environment Variables:** Variables injected into the process environment. While easy to implement, they can be inadvertently exposed through crash dumps, `phpinfo()`, or by running `printenv` within the container.
*   **Docker Secrets:** A secure vault mechanism designed for sensitive data (passwords, API keys). Secrets are encrypted at rest and mounted into containers as in-memory `tmpfs` files, never written to the persistent disk. While our current architecture utilizes `.env` files for localized deployment simplicity, migrating to Docker Swarm and Docker Secrets would be the next logical step for production-level credential management.

### 3. Docker Network vs. Host Network
*   **Host Network (`network_mode: host`):** Binds the container directly to the host's network interfaces. This removes network isolation, increases the risk of port collisions, and exposes internal services to external threats.
*   **Docker Custom Bridge Network:** For this project, a dedicated, isolated bridge network (`inception_network`) was implemented. This allows containers to communicate securely via internal DNS resolution (e.g., WordPress connecting to `mariadb:3306`) while ensuring the database remains completely inaccessible from the host or external internet. Only NGINX (Port 443) acts as the secure gateway.

### 4. Docker Volumes vs. Bind Mounts
*   **Bind Mounts:** Maps a specific, hardcoded path from the host OS to the container. This causes dependency issues related to host folder structures and permission conflicts.
*   **Docker Named Volumes:** Managed directly by the Docker daemon (typically under `/var/lib/docker/volumes`). Named volumes abstract the underlying host filesystem, ensuring persistent data storage that survives container destruction, while automatically handling complex permission matrices.

## 🚀 Deployment Instructions

### Prerequisites
1.  **Operating System:** Debian/Ubuntu based Linux distribution (or MacOS via Docker Desktop).
2.  **Dependencies:** Ensure `docker`, `docker-compose`, and `make` are installed.
3.  **Host Resolution:** Modify your host machine's `/etc/hosts` file to route traffic properly:
    ```bash
    127.0.0.1 muhaoz.42.fr
    ```

### Build and Execution
Navigate to the root directory containing the `Makefile` and execute the following commands:

*   **Initialize the Infrastructure:**
    ```bash
    make
    ```
    *This command creates necessary persistent directories, builds the custom Docker images, and launches the orchestration in detached mode.*

*   **Graceful Shutdown:**
    ```bash
    make down
    ```
    *Safely stops the containers without destroying the persistent volumes.*

*   **Complete Teardown & Purge:**
    ```bash
    make fclean
    ```
    *WARNING: This stops all services, removes images, networks, and permanently deletes all persistent database and website files from the host machine.*

## 📚 Technical Resources
*   [Docker Core Documentation](https://docs.docker.com/engine/)
*   [NGINX Reverse Proxy Configuration](https://docs.nginx.com/nginx/admin-guide/web-server/reverse-proxy/)
*   [MariaDB Server Administration](https://mariadb.com/kb/en/library/)
*   [WP-CLI Official Documentation](https://make.wordpress.org/cli/handbook/)
*   **AI Collaboration Notice:** Generative AI (Gemini) was utilized during the development lifecycle as an interactive debugging tool. It provided targeted assistance in resolving complex YAML indentation errors, optimizing bash script syntax (specifically escaping characters in the MariaDB automated setup), and structuring this technical documentation to meet professional standards.