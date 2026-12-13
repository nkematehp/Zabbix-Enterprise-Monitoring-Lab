# Docker Installation

I installed Docker Engine and Docker Compose on the monitoring server to run Zabbix Server, PostgreSQL and the Zabbix Web Interface as containers.

## Monitoring Server

| Property | Value |
|---|---|
| Operating System | Ubuntu Server 22.04 LTS |
| Hostname | monitoring-server |
| IP Address | 192.168.211.156 |
| Role | Infrastructure Monitoring Server |

## System Preparation

Before installing Docker, I updated the system packages and installed the required dependencies.

```bash
sudo apt update
sudo apt upgrade -y
sudo apt install -y ca-certificates curl
```

## Docker Repository Configuration

I created the keyrings directory, downloaded the official Docker GPG key and set the required permissions.

```bash
sudo install -m 0755 -d /etc/apt/keyrings

sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
-o /etc/apt/keyrings/docker.asc

sudo chmod a+r /etc/apt/keyrings/docker.asc
```

I then added the official Docker repository to the system.

```bash
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
https://download.docker.com/linux/ubuntu \
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

## Docker Installation

After updating the package index, I installed Docker Engine, Docker CLI, containerd and the Docker Buildx and Compose plugins.

```bash
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

## Installation Verification

I checked the installed Docker and Docker Compose versions and verified that the Docker service was running.

```bash
docker --version
docker compose version
systemctl status docker
```

To confirm that Docker could pull and run containers, I ran the Hello World container.

```bash
sudo docker run hello-world
```

![Docker Installation Verification](../screenshots/docker-installation-verification.png)

## References

- [Docker Engine Installation for Ubuntu](https://docs.docker.com/engine/install/ubuntu/)