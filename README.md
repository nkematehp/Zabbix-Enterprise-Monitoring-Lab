# Zabbix Infrastructure Monitoring Homelab

A production-inspired infrastructure monitoring homelab demonstrating the deployment, configuration, and operation of Zabbix using Docker to monitor Linux and Windows systems, infrastructure services, and application health.

## Project Status

🚧 Documentation is currently in progress.

The lab environment has been built, and I am currently finalizing the deployment guides, monitoring configuration notes, screenshots, and troubleshooting documentation. The remaining documentation will be added gradually as the project is cleaned up and organized.

## Project Overview

This project demonstrates the deployment and configuration of a centralized infrastructure monitoring platform using **Zabbix** running in Docker.

The monitoring environment provides real-time visibility into Linux and Windows systems by collecting performance metrics, monitoring host availability, visualizing resource utilization, and generating alerts for infrastructure issues.

## Related Project

This project builds upon the virtual environment created for my **[Wazuh SOC Detection Homelab](https://github.com/nkematehp/wazuh-soc-detection-home-lab)**.

The operating systems, virtual network, and infrastructure remain the same, while this project focuses on deploying and configuring **Zabbix** for infrastructure monitoring, visualization, and alerting.

## Features

- Docker-based Zabbix deployment
- Linux and Windows endpoint monitoring
- Monitoring server self-monitoring
- Host availability monitoring
- CPU, memory, disk, and network monitoring
- Performance graphs
- Trigger-based monitoring
- Email alert notifications
- Zabbix Web Interface
- PostgreSQL backend

## Monitoring Scope

The Zabbix monitoring platform currently monitors the following systems:

- Monitoring Server
- Ubuntu Server
- Windows Endpoint

The project focuses on host monitoring, resource utilization, service availability, and infrastructure alerting using Zabbix Agents.

## Lab Environment

| System | Role | IP Address | RAM | vCPU |
|---------|------|------------|------|------|
| Monitoring Server | Ubuntu 22.04 LTS | 192.168.211.156 | 4 GB | 2 |
| Ubuntu Server | Ubuntu Server 24.04 LTS | 192.168.211.157 | 1 GB | 1 |
| Windows Endpoint | Windows 10 | 192.168.211.158 | 2 GB | 2 |

The operating systems and virtual machines used in this project were previously deployed as part of my **Wazuh SOC Detection Homelab**. This project begins with Docker installation and focuses entirely on infrastructure monitoring using Zabbix.

## Technologies Used

### Monitoring

- Zabbix 7.x
- Zabbix Agent

### Containerization

- Docker
- Docker Compose

### Database

- PostgreSQL

### Operating Systems

- Ubuntu 22.04 LTS
- Ubuntu Server 24.04 LTS
- Windows 10

### Virtualization

- VMware Workstation Pro

## Architecture

The monitoring architecture consists of a Docker-hosted Zabbix Server that collects metrics from Linux and Windows endpoints through Zabbix Agents. Collected data is stored in PostgreSQL and visualized through the Zabbix Web Interface.

![Zabbix Architecture](architecture/zabbix-architecture.png)

## Network Topology

The monitoring server hosts the Zabbix Server, PostgreSQL database, and Web Interface inside Docker containers. Linux and Windows endpoints communicate with the monitoring server over the virtual network.

![Network Topology](architecture/network-topology.png)

## Installation Guide

The deployment documentation currently includes:

- [Docker Installation](deployment/docker-installation.md)
- [Zabbix Installation](deployment/zabbix-installation.md)
- [Linux Agent Installation](deployment/linux-agent-installation.md)
- [Windows Endpoint Agent Installation](deployment/windows-endpoint-agent.md)
- [Host Registration](deployment/host-registration.md)

Additional deployment and monitoring documentation will be added as the project evolves.

## Monitoring Configuration

The monitoring platform currently includes:

- Linux and Windows agent monitoring
- Host registration
- Monitoring templates
- Performance graphs
- Dashboards
- Trigger-based monitoring

Additional monitoring documentation will be added as the project progresses.

## Alert Configuration

Documentation for email notifications and alert actions will be added in a future update.

## Dashboard Overview

![Dashboard Overview](screenshots/zabbix-dashboard.png)

## Repository Structure

```text
zabbix-enterprise-monitoring-lab/
│
├── README.md
│
├── architecture/
│   ├── network-topology.png
│   └── zabbix-architecture.png
│
├── configuration/
│
├── dashboards/
│
├── deployment/
│   ├── docker-installation.md
│   ├── host-registration.md
│   ├── linux-agent-installation.md
│   ├── windows-endpoint-agent.md
│   └── zabbix-installation.md
│
├── investigations/
│
├── notes/
│
├── screenshots/
│   ├── docker-installation-verification.png
│   ├── host-registration.png
│   ├── linux-agent-service-status.png
│   ├── registered-hosts.png
│   ├── windows-agent-configuration.png
│   ├── zabbix-architecture.png
│   ├── zabbix-dashboard.png
│   └── zabbix-login-page.png
│
└── trigger-tests/
```

## Project Workflow

1. Install Docker
2. Deploy the Zabbix monitoring platform
3. Install the Linux agents
4. Install the Windows agent
5. Register monitored hosts
6. Configure monitoring templates
7. Configure dashboards
8. Configure triggers
9. Configure email notifications
10. Perform trigger testing


## Author

**Princewill Nkemateh**