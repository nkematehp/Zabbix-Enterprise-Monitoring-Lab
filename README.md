# Zabbix Infrastructure Monitoring Homelab

A Zabbix-based infrastructure monitoring homelab for monitoring host availability, network connectivity, CPU and memory utilization, and Wazuh availability across Windows and Linux systems.

## Features

- Docker-based Zabbix deployment
- Windows and Linux host monitoring
- Zabbix agent availability monitoring
- ICMP-based network monitoring
- CPU and memory monitoring
- Wazuh service, API and agent availability monitoring
- Custom monitoring items and triggers
- Infrastructure monitoring dashboards
- Problem and recovery email notifications

## Why I Built This

I built this project to gain hands-on experience with Zabbix, particularly in configuring infrastructure monitoring, creating dashboards, extending monitoring through custom scripts and testing automated alerts.

I also wanted to understand how monitoring tools can help identify and troubleshoot infrastructure failures.

## Related Project

This project builds on my [Wazuh SOC Detection Homelab](https://github.com/nkematehp/wazuh-soc-detection-home-lab), using the existing monitoring server and endpoints.

While the Wazuh project focuses on security monitoring and threat detection, this project focuses on infrastructure availability and performance.

## Lab Environment

| System | Role | IP Address | RAM | vCPU |
|---|---|---|---|---|
| Monitoring Server | Zabbix and Wazuh Server | 192.168.211.156 | 6 GB | 2 |
| Ubuntu Server | Linux Endpoint | 192.168.211.157 | 1 GB | 1 |
| Windows 10 Home | Windows Endpoint | 192.168.211.158 | 2 GB | 2 |

The Zabbix Server monitors three hosts:

- monitoring-server
- ubuntu-server
- windows-endpoint

## Architecture

Zabbix Server, PostgreSQL and the Zabbix web interface run in Docker containers on the monitoring server. Wazuh runs directly on the same host.

Zabbix agents collect monitoring data from all three hosts, while the ICMP Ping template is used to monitor network reachability.

![Zabbix Architecture](architecture/zabbix-architecture.png)

![Network Topology](architecture/network-topology.png)

## Technologies Used

- VMware Workstation Pro
- Ubuntu Server 22.04 LTS
- Ubuntu Server 24.04 LTS
- Windows 10 Home
- Docker and Docker Compose
- Zabbix 7.0 LTS
- Zabbix Agent and Zabbix Agent 2
- PostgreSQL
- Wazuh
- Bash
- REST API
- ICMP
- SMTP

## Monitoring Configuration

I used the existing Zabbix agent templates for host availability, CPU and memory monitoring, and the ICMP Ping template for network connectivity.

Custom monitoring items and triggers were configured for Wazuh availability.

- [Wazuh Availability Configuration](configuration/wazuh-availability.md)
- [Trigger Configuration](configuration/trigger-configuration.md)
- [Dashboard Configuration](configuration/dashboard-configuration.md)
- [Email Notification Configuration](configuration/email-notifications.md)

## Monitoring Reports

I performed controlled failure and resource utilization tests to observe how Zabbix responds to different monitoring conditions.

The following reports document the test procedures and available results.

- [Host Availability Monitoring](monitoring/host-availability.md)
- [Network Connectivity Monitoring](monitoring/network-connectivity.md)
- [CPU Utilization Monitoring](monitoring/cpu-utilization.md)
- [Memory Utilization Monitoring](monitoring/memory-utilization.md)
- [Wazuh Availability Monitoring](monitoring/wazuh-availability.md)
- [Email Notification Testing](monitoring/email-notifications.md)

## Screenshots

### Infrastructure Overview

![Infrastructure Overview](screenshots/dashboard-infrastructure-overview.png)

### Network and Wazuh Availability

![Network and Wazuh Availability](screenshots/dashboard-network-wazuh.png)

### Registered Hosts

![Registered Hosts](screenshots/registered-hosts.png)

### Wazuh Availability Alerts

![Wazuh Availability Alerts](screenshots/wazuh-availability-problem.png)

### Email Notifications

![Email Notifications](screenshots/zabbix-email-notifications.png)

## Repository Structure

```text
zabbix-enterprise-monitoring-lab/
├── README.md
│
├── architecture/
│   ├── network-topology.png
│   └── zabbix-architecture.png
│
├── setup/
│   ├── docker-installation.md
│   ├── zabbix-installation.md
│   ├── docker-compose.yml
│   ├── agent-deployment.md
│   └── host-registration.md
│
├── configuration/
│   ├── scripts/
│   ├── wazuh.conf
│   ├── wazuh-availability.md
│   ├── trigger-configuration.md
│   ├── dashboard-configuration.md
│   └── email-notifications.md
│
├── monitoring/
│   ├── host-availability.md
│   ├── network-connectivity.md
│   ├── cpu-utilization.md
│   ├── memory-utilization.md
│   ├── wazuh-availability.md
│   └── email-notifications.md
│
├── screenshots/
│
└── notes/
    ├── lessons-learned.md
    └── recommendations.md
```

## Setup Documentation

- [Docker Installation](setup/docker-installation.md)
- [Zabbix Installation](setup/zabbix-installation.md)
- [Docker Compose Configuration](setup/docker-compose.yml)
- [Agent Deployment](setup/agent-deployment.md)
- [Host Registration](setup/host-registration.md)

## Setup Order

1. Docker Installation
2. Zabbix Installation
3. Agent Deployment
4. Host Registration
5. Network Connectivity and Wazuh Monitoring Configuration
6. Trigger Configuration
7. Dashboard Configuration
8. Email Notification Configuration
9. Monitoring and Failure Testing

## Project Notes

- [Lessons Learned](notes/lessons-learned.md)
- [Recommendations](notes/recommendations.md)

## Author

**Princewill Nkemateh**