# Docker Installation

## Overview

This document describes the installation of Docker Engine and Docker Compose on the monitoring server. Docker provides the container runtime required to deploy the PostgreSQL database, Zabbix Server, and Zabbix Web Interface as containerized services.

## Objective

The objective of this deployment is to prepare the monitoring server for hosting the Zabbix monitoring platform using Docker containers.

## Monitoring Server

| Property | Value |
|----------|-------|
| Operating System | Ubuntu Server 22.04 LTS |
| Hostname | Monitoring Server |
| Role | Infrastructure Monitoring Server |

## Update the System

Before installing Docker, the monitoring server was updated to ensure the latest package information and software updates were applied.

```bash
sudo apt update
```

```bash
sudo apt upgrade -y
```

## Install Docker Prerequisites

Docker prerequisites were installed before adding the official Docker repository.

```bash
sudo apt install -y ca-certificates curl
```

Create the directory used to store the Docker repository signing key.

```bash
sudo install -m 0755 -d /etc/apt/keyrings
```

Download the official Docker GPG key.

```bash
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
-o /etc/apt/keyrings/docker.asc
```

Set the appropriate permissions for the key.

```bash
sudo chmod a+r /etc/apt/keyrings/docker.asc
```

## Add the Docker Repository

Add the official Docker repository to the system.

```bash
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
https://download.docker.com/linux/ubuntu \
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

Update the package index.

```bash
sudo apt update
```

## Install Docker Engine

Install Docker Engine, Docker CLI, Docker Compose, Buildx, and the container runtime.

```bash
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

## Verify the Installation

Verify that Docker Engine and Docker Compose have been installed successfully.

Check the installed Docker version.

```bash
docker --version
```

Verify the Docker Compose plugin.

```bash
docker compose version
```

Verify that the Docker service is running.

```bash
systemctl status docker
```

Run the Docker Hello World container to verify that Docker can successfully pull and execute container images.

```bash
sudo docker run hello-world
```

![Docker Installation Verification](../screenshots/docker-installation-verification.png)

## Summary

Docker Engine and Docker Compose were successfully installed on the monitoring server using the official Docker repository.

The installation was verified by confirming the Docker service was running and successfully executing the Docker Hello World container.

With Docker operational, the monitoring server was ready for the deployment of the PostgreSQL database, Zabbix Server, and Zabbix Web Interface using Docker Compose.

## References

- Docker Engine Installation for Ubuntu
  https://docs.docker.com/engine/install/ubuntu/

## Next

Continue with the Zabbix deployment.

```text
deployment/zabbix-installation.md
```