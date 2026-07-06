# Host Registration

## Overview

This document describes the registration of monitored hosts in the Zabbix Web Interface.

After installing the Zabbix Agent on each system, the hosts were added to the Zabbix Server to enable centralized infrastructure monitoring.

## Registered Hosts

| Host | Operating System | IP Address |
|------|------------------|------------|
| Monitoring Server | Ubuntu 22.04 LTS | 192.168.211.156 |
| Ubuntu Server | Ubuntu Server 24.04 LTS | 192.168.211.157 |
| Windows Endpoint | Windows 10 | 192.168.211.158 |

## Create a New Host

From the Zabbix Dashboard, navigate to:

```text
Data Collection → Hosts → Create Host
```

Configure the host by specifying:

- Host Name
- Host Group
- Interface Type
- Agent IP Address
- Port
- Monitoring Template

The same procedure was followed for all three monitored systems.

![Host Registration](../screenshots/host-registration.png)

## Verify Host Connectivity

After registering all monitored systems, the Zabbix Server successfully established communication with each host.

The Monitoring Server, Ubuntu Server, and Windows Endpoint all reported an **Available** status, confirming successful communication between the agents and the Zabbix Server.

![Registered Hosts](../screenshots/registered-hosts.png)

## Summary

All monitored systems were successfully registered with the Zabbix Server.

The monitoring platform is now collecting availability and performance data from each host.

## Next

Configure monitoring templates for the registered hosts.

```text
deployment/template-configuration.md
```