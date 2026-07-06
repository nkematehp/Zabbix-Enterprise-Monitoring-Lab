# Windows Agent Installation

## Overview

This document describes the installation and configuration of the Zabbix Agent on the Windows endpoint.

## Reference Documentation

https://www.zabbix.com/download_agents

## Target System

- Windows 10
- IP Address: 192.168.211.158

## Download the Zabbix Agent

Download the latest Windows Agent installer from the official Zabbix download page.

## Install the Zabbix Agent

Run the installer.

Configure the following settings during installation.

| Setting | Value |
|---------|-------|
| Host Name | DESKTOP-1U3SFQM |
| Zabbix Server | 192.168.211.156 |
| Server or Proxy for Active Checks | 192.168.211.156 |
| Agent Listen Port | 10050 |

![Windows Agent Configuration](../screenshots/windows-agent-configuration.png)

Complete the installation wizard.

## Verify the Installation

Verify that the Zabbix Agent service is running.

```powershell
Get-Service "Zabbix Agent"
```

Expected result:

```text
Status : Running
```

## Screenshots

- Windows Agent Configuration

## Summary

The Zabbix Agent was successfully installed and configured on the Windows endpoint. The agent is now ready to communicate with the Zabbix Server for centralized infrastructure monitoring.

## Next

Proceed with host registration in the Zabbix Web Interface.

```text
deployment/host-registration.md
```