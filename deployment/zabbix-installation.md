# Zabbix Installation

## Overview

This document describes the deployment of the Zabbix monitoring platform using Docker Compose on the monitoring server.

The deployment consists of three containerized services: PostgreSQL, Zabbix Server, and the Zabbix Web Interface. Together, these services provide the centralized infrastructure monitoring platform used throughout this homelab.

## Objective

The objective of this deployment is to install and configure the core Zabbix components required to collect, process, and visualize infrastructure monitoring data from monitored Linux and Windows systems.

## Create the Deployment Directory

A dedicated project directory was created on the monitoring server to store the Docker Compose configuration.

```bash
mkdir ~/zabbix
```

Navigate to the project directory.

```bash
cd ~/zabbix
```

Verify the current working directory.

```bash
pwd
```

## Create the Docker Compose Configuration

A custom Docker Compose configuration file was created to deploy the Zabbix monitoring platform.

```bash
nano docker-compose.yml
```

The configuration defines the following services:

- PostgreSQL
- Zabbix Server
- Zabbix Web Interface

It also specifies the required environment variables, persistent storage volumes, Docker networking, service dependencies, and port mappings required for the deployment.

The complete Docker Compose configuration is available in the repository.

```text
configuration/docker-compose.yml
```

## Deploy the Monitoring Platform

After completing the Docker Compose configuration, the monitoring platform was deployed using Docker Compose.

```bash
sudo docker compose up -d
```

Docker automatically downloaded the required images from Docker Hub and created the containers defined in the Docker Compose configuration.

## Verify the Deployment

The running containers were verified after deployment.

```bash
sudo docker ps
```

Successful deployment confirms that the following containers are running:

- PostgreSQL
- Zabbix Server
- Zabbix Web Interface

## Access the Zabbix Web Interface

Once the deployment completed successfully, the Zabbix Web Interface became accessible through the monitoring server.

```text
http://192.168.211.156:8080
```

The default login credentials are:

| Username | Password |
|----------|----------|
| Admin | zabbix |

The login page confirms that the Zabbix Web Interface has been deployed successfully.

![Zabbix Login Page](../screenshots/zabbix-login-page.png)

After successful authentication, the Zabbix Dashboard provides a centralized view of the monitoring environment and confirms that the monitoring platform is operating correctly.

![Zabbix Dashboard](../screenshots/zabbix-dashboard.png)

## Summary

In this stage, the Zabbix monitoring platform was successfully deployed using Docker Compose.

The monitoring server now hosts the following services:

- PostgreSQL
- Zabbix Server
- Zabbix Web Interface

With the monitoring platform operational, the next stage of the deployment is installing and configuring the Zabbix Agent on the monitoring server before onboarding additional Linux and Windows hosts for centralized infrastructure monitoring.

## Next

With the Zabbix monitoring platform successfully deployed, the next step is to install the Zabbix Agent on the monitoring server.

```text
deployment/monitoring-server-agent.md
```