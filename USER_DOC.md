📘 System Operator & End-User Guide

Welcome to the Inception infrastructure. This document is written for end-users, system administrators, and evaluators who need to operate the web stack, manage its services, or troubleshoot basic operational issues.

1. What's Inside the Box?

This system is a fully automated, containerized web infrastructure consisting of three main components:

The Gateway (NGINX): Secures all incoming web traffic using TLS encryption. It only accepts secure HTTPS connections on port 443.

The Content Engine (WordPress): The application layer that serves the website.

The Vault (MariaDB): A securely isolated database that stores all website content and user configurations. It cannot be accessed directly from the outside internet.

2. Operating the Services

The entire infrastructure is controlled through simple commands using the provided Makefile. Open your terminal in the root folder of the project and use the following:

🟢 Starting the Infrastructure

make

What it does: Builds the network, downloads necessary packages, sets up the database, installs WordPress, and starts all services in the background.

Note: On the very first run, please allow 15-20 seconds for the automated WordPress setup script to finish configuring the database before accessing the site.

🔴 Stopping the Infrastructure

make down

What it does: Safely powers down all running containers.

Note: Your data (website posts, themes, database users) is completely safe and will be waiting for you the next time you start the system.

💥 Total Factory Reset

make fclean

What it does: Destroys everything. It stops the containers, removes the custom networks, and permanently deletes all data volumes from your host machine.

Warning: Use this only if you want to start from absolute zero.

3. Accessing the Platform

Browsing the Website

Open a web browser.

Navigate to: https://muhaoz.42.fr

Security Warning Expected: Since this project uses a self-signed, locally generated SSL certificate (instead of a paid commercial one), your browser will warn you that the connection is "Not Private". Click on Advanced and select Proceed to muhaoz.42.fr to view the site safely.

Managing the Website (Admin Dashboard)

Navigate to: https://muhaoz.42.fr/wp-admin

Log in using the Administrator credentials configured in your environment setup.

4. Credential Management (.env)

There are no hardcoded passwords in this project. All usernames, passwords, and database names are strictly managed via a central .env file located in the srcs/ directory.

To change a password: You must edit the .env file before running make for the first time.

If the database has already been created, altering the .env file will not change the existing passwords inside the database. You must run make fclean to wipe the old data and rebuild with the new credentials.

5. Basic Troubleshooting

If the website fails to load or acts unexpectedly, you can quickly diagnose the issue:

Check System Health: Run docker ps in your terminal. You should see three containers (nginx, wordpress, mariadb) with their status showing as "Up".

Read the Logs: If a container is missing or crashing, you can read its internal error log by running:

docker logs nginx

docker logs wordpress

docker logs mariadb