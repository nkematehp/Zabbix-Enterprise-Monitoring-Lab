# Linux Agent Installation

## Overview

This document describes the installation and configuration of the Zabbix Agent on Linux systems within the monitoring environment.

The same installation procedure was used for both the Monitoring Server and the Ubuntu Server. The only difference is the agent configuration, as the Monitoring Server communicates with a Docker-hosted Zabbix Server.

## Reference Documentation

https://www.zabbix.com/download

## Target Systems

| Host | Operating System | IP Address |
|------|------------------|------------|
| Monitoring Server | Ubuntu 22.04 LTS | 192.168.211.156 |
| Ubuntu Server | Ubuntu Server 24.04 LTS | 192.168.211.157 |

## Download the Zabbix Repository Package

Navigate to the official Zabbix download page and select the appropriate Agent package for Ubuntu.

Download:

```text
zabbix-release_latest+ubuntu22.04_all.deb
```

## Install the Repository Package

```bash
sudo dpkg -i zabbix-release_latest+ubuntu22.04_all.deb
```

Update the package repository.

```bash
sudo apt update
```

## Install the Zabbix Agent

```bash
sudo apt install zabbix-agent2 -y
```

## Configure the Monitoring Server

Open the Zabbix Agent configuration file.

```bash
sudo nano /etc/zabbix/zabbix_agent2.conf
```

Update the following parameters.

```text
Server=192.168.211.156,172.18.0.2
ServerActive=192.168.211.156
Hostname=Monitoring Server
```

The additional Docker network IP address (`172.18.0.2`) corresponds to the Zabbix Server container running on the monitoring server.

The Docker container IP address can be obtained using:

```bash
docker inspect -f '{{range.NetworkSettings.Networks}}{{.IPAddress}}{{end}}' zabbix-server
```

Save the configuration file.


## Configure the Ubuntu Server

Open the agent configuration file.

```bash
sudo nano /etc/zabbix/zabbix_agent2.conf
```

Update the following parameters.

```text
Server=192.168.211.156
ServerActive=192.168.211.156
Hostname=Ubuntu Server
```

Save the configuration file.


## Enable and Start the Agent

Enable the Zabbix Agent service.

```bash
sudo systemctl enable zabbix-agent2
```

Start the service.

```bash
sudo systemctl start zabbix-agent2
```

## Verify the Installation

Verify that the Zabbix Agent service is running.

```bash
sudo systemctl status zabbix-agent2
```

![Zabbix Agent Service Status](../screenshots/linux-agent-service-status.png)

## Summary

The Zabbix Agent was successfully installed and configured on both Linux systems.

The Monitoring Server and Ubuntu Server are now prepared to communicate with the centralized Zabbix monitoring platform for infrastructure monitoring.

## Next

Register the monitored hosts in the Zabbix Web Interface.

```text
deployment/host-registration.md
```