# Host Registration

After deploying the Zabbix agents, I registered the three hosts in Zabbix for centralized infrastructure monitoring.

## Registered Hosts

| Host | Operating System | IP Address |
|---|---|---|
| monitoring-server | Ubuntu Server 22.04 LTS | 192.168.211.156 |
| ubuntu-server | Ubuntu Server 24.04 LTS | 192.168.211.157 |
| windows-endpoint | Windows 10 Home | 192.168.211.158 |

## Host Registration

From the Zabbix Web Interface, I navigated to **Data collection → Hosts → Create host**.

I configured each host using the following parameters:

| Parameter | Value |
|---|---|
| Host name | Name of the monitored host |
| Visible name | Descriptive name of the monitored host |
| Host group | Appropriate Linux or Windows host group |
| Interface type | Agent |
| IP address | IP address of the monitored host |
| Port | 10050 |
| Template | Linux by Zabbix agent or Windows by Zabbix agent |

The Linux hosts were linked to the `Linux by Zabbix agent` template, while the Windows endpoint was linked to the `Windows by Zabbix agent` template.

These templates use passive agent checks, allowing the Zabbix Server to collect monitoring data from each host through TCP port 10050.

The agent configuration is documented in [Agent Deployment](agent-deployment.md).

![Host Registration](../screenshots/host-registration.png)

I followed the same procedure for all three hosts using their respective IP addresses and templates.

## Host Connectivity Verification

After registering the hosts, I returned to **Data collection → Hosts** to check their availability.

All three hosts were enabled and displayed a green ZBX availability indicator, confirming successful communication between the Zabbix Server and their respective agents.

![Registered Hosts](../screenshots/registered-hosts.png)