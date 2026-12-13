# Agent Deployment

I installed Zabbix Agent 2 on both Linux servers and the standard Zabbix Agent on the Windows endpoint to collect infrastructure monitoring data.

## Target Systems

| Host | Operating System | IP Address | Agent |
|---|---|---|---|
| monitoring-server | Ubuntu Server 22.04 LTS | 192.168.211.156 | Zabbix Agent 2 |
| ubuntu-server | Ubuntu Server 24.04 LTS | 192.168.211.157 | Zabbix Agent 2 |
| windows-endpoint | Windows 10 Home | 192.168.211.158 | Zabbix Agent |

## Linux Agent Deployment

### Repository Configuration and Installation

I downloaded the appropriate repository packages from the official Zabbix download page based on the Ubuntu version running on each server.

On the monitoring server (Ubuntu 22.04):

```bash
sudo dpkg -i zabbix-release_latest+ubuntu22.04_all.deb
```

On the Ubuntu server (Ubuntu 24.04):

```bash
sudo dpkg -i zabbix-release_latest+ubuntu24.04_all.deb
```

After adding the repositories, I updated the package index and installed Zabbix Agent 2 on both servers.

```bash
sudo apt update
sudo apt install zabbix-agent2 -y
```

### Monitoring Server Configuration

Since Zabbix Server runs inside a Docker container on the monitoring server, I needed its container IP address to allow passive agent connections.

```bash
sudo docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' zabbix-server
```

I opened the agent configuration file.

```bash
sudo nano /etc/zabbix/zabbix_agent2.conf
```

The following parameters were configured:

```text
Server=192.168.211.156,172.18.0.2
ServerActive=192.168.211.156
Hostname=monitoring-server
```

The `Server` parameter includes the monitoring server's IP address and the Zabbix Server container's IP address.

The container IP address can change when the container is recreated. If this happens, the address in the agent configuration must be checked and updated accordingly.

### Ubuntu Server Configuration

On `ubuntu-server`, I opened the same agent configuration file.

```bash
sudo nano /etc/zabbix/zabbix_agent2.conf
```

I configured the agent to communicate with the monitoring server.

```text
Server=192.168.211.156
ServerActive=192.168.211.156
Hostname=ubuntu-server
```

### Service Verification

After configuring both Linux agents, I enabled the services to start automatically at boot and restarted them to apply the configuration.

```bash
sudo systemctl enable zabbix-agent2
sudo systemctl restart zabbix-agent2
```

I verified that the agent service was running on both servers.

```bash
sudo systemctl status zabbix-agent2
```

![Zabbix Agent Service Status](../screenshots/linux-agent-service-status.png)

## Windows Agent Deployment

### Installation and Configuration

I downloaded the Windows Zabbix Agent MSI installer and configured the following settings during installation:

| Setting | Value |
|---|---|
| Host Name | DESKTOP-1U3SFQM |
| Zabbix Server | 192.168.211.156 |
| Server or Proxy for Active Checks | 192.168.211.156 |
| Agent Listen Port | 10050 |

![Windows Agent Configuration](../screenshots/windows-agent-configuration.png)

The hostname used during installation differs from the host name registered in Zabbix (`windows-endpoint`). This does not affect passive agent checks.

### Service Verification

After completing the installation, I checked the Zabbix Agent service using PowerShell.

```powershell
Get-Service "Zabbix Agent"
```

The service was running.

## References

- [Zabbix Download](https://www.zabbix.com/download)
- [Zabbix Agent Download](https://www.zabbix.com/download_agents)