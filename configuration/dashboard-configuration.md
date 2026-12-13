# Dashboard Configuration

I created a dashboard named **Enterprise Infrastructure Monitoring** to monitor the infrastructure from a single location without navigating between individual hosts and monitoring items.

The dashboard consists of two pages covering general infrastructure monitoring, network connectivity and Wazuh availability.

## Infrastructure Overview

I created the dashboard under **Dashboards → All dashboards → Create dashboard**.

The first page provides an overview of host availability, infrastructure problems, CPU utilization and memory utilization across the three monitored hosts.

The following widgets were configured:

| Widget | Type |
|---|---|
| Infrastructure Alerts | Problems |
| Host Availability Overview | Host availability |
| CPU Utilization – Monitoring Server | Graph |
| Memory Utilization – Monitoring Server | Graph |
| CPU Utilization – Ubuntu Server | Graph |
| Memory Utilization – Ubuntu Server | Graph |
| CPU Utilization – Windows Endpoint | Graph |
| Memory Utilization – Windows Endpoint | Graph |

The Infrastructure Alerts widget displays recent problems and recovery events, while the Host Availability Overview shows the availability of the Zabbix agent interfaces.

I created separate CPU and memory utilization graphs for each host to make it easier to identify resource utilization problems and compare performance across the monitored systems.

The dashboard time range was set to **Last 1 hour**.

![Infrastructure Overview](../screenshots/dashboard-infrastructure-overview.png)

## Network and Wazuh Availability

After configuring ICMP monitoring and the custom Wazuh monitoring items, I added a second page named **Network and Wazuh Availability**.

Rather than creating a separate widget for each monitoring item, I used the **Top hosts** widget to group related values into tables.

### Network Connectivity Overview

This widget displays network reachability, packet loss and response time across all three hosts. The host limit was set to three.

| Column | Data | Item |
|---|---|---|
| Host | Host name | — |
| ICMP Status | Item value | ICMP ping |
| Packet Loss | Item value | ICMP loss |
| Response Time | Item value | ICMP response time |

The ICMP status shows whether a host responds to ping independently of its Zabbix agent availability.

### Wazuh Central Services

I configured this widget to display the status of the central Wazuh components running on `monitoring-server`.

| Column | Data | Item |
|---|---|---|
| Host | Host name | — |
| Manager | Item value | Wazuh Manager Status |
| Indexer | Item value | Wazuh Indexer Status |
| Dashboard | Item value | Wazuh Dashboard Status |
| API | Item value | Wazuh API Status |

The three services report `active` when running. The API monitoring item returns `1` when the authenticated health check succeeds and `0` when it fails.

### Wazuh Agent Connectivity

This widget displays the connection status of both Wazuh agents as reported by the Wazuh API.

Although the agents run on separate endpoints, both monitoring items are collected from `monitoring-server`.

| Column | Item |
|---|---|
| Ubuntu Agent | Wazuh Ubuntu Agent Connectivity |
| Windows Agent | Wazuh Windows Agent Connectivity |

An `active` value indicates that the agent is connected to the Wazuh Manager.

### Wazuh Agent Service Status

I also configured a widget to monitor the local Wazuh agent service on `ubuntu-server` and `windows-endpoint`.

| Column | Data | Item |
|---|---|---|
| Host | Host name | — |
| Service Status | Item value | Wazuh Agent Status |

The Ubuntu service reports `active`, while the Windows service returns `0` when running.

Monitoring both service status and agent connectivity helps determine whether an availability problem is related to the local agent service or communication with the Wazuh Manager.

All four widgets were configured with a refresh interval of one minute. Item values were displayed without aggregation or additional colour thresholds.

![Network and Wazuh Availability](../screenshots/dashboard-network-wazuh.png)

## Verification

After completing the configuration, I verified that all twelve widgets were displaying monitoring data.

All three hosts were available and responding to ICMP requests, with no packet loss recorded at the time of verification.

The Wazuh central services were running, the API was available, and both endpoint agents were running and connected to the manager.

The dashboard also displayed previously resolved ICMP and Zabbix agent availability problems, allowing me to view both infrastructure failures and recovery events.