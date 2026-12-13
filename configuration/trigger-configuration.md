# Trigger Configuration

After configuring the Wazuh monitoring items, I reviewed the existing Zabbix triggers and created additional triggers to monitor Wazuh service availability and agent connectivity.

## Existing Infrastructure Triggers

The Linux and Windows monitoring templates already provided triggers for:

- Zabbix agent availability
- High CPU utilization
- High memory utilization
- Network interface link status

These triggers were already enabled, so I retained them rather than creating duplicates.

## ICMP Triggers

I linked the `ICMP Ping` template to all three monitored hosts to monitor network reachability independently of Zabbix agent availability.

The template provided the following triggers:

| Trigger | Severity | Condition |
|---|---|---|
| Unavailable by ICMP ping | High | Three consecutive failed ICMP checks |
| High ICMP ping loss | Warning | Packet loss above 20% for five minutes, but below 100% throughout that period |
| High ICMP ping response time | Warning | Average response time above 150 ms over five minutes |

The packet loss and response time thresholds were defined by the following template macros:

| Macro | Value |
|---|---|
| `{$ICMP_LOSS_WARN}` | 20 |
| `{$ICMP_RESPONSE_TIME_WARN}` | 0.15 |

I retained the existing trigger expressions and dependencies provided by the template.

## Wazuh Triggers

To create the custom Wazuh triggers, I navigated to **Data collection → Hosts**, selected the appropriate host, opened **Triggers** and clicked **Create trigger**.

The following settings were used across all seven custom triggers:

| Parameter | Value |
|---|---|
| Operational data | `{ITEM.LASTVALUE1}` |
| OK event generation | Expression |
| PROBLEM event generation mode | Single |
| OK event closes | All problems |
| Allow manual close | Disabled |
| Status | Enabled |

I assigned the tags `component: wazuh` and `scope: availability` to make the triggers easier to identify and filter.

### Wazuh Manager

I assigned the manager a High severity because it is responsible for receiving and processing security events from the monitored endpoints.

**Host:** monitoring-server  
**Trigger:** Wazuh Manager is not running  
**Severity:** High

```text
last(/monitoring-server/systemd.unit.info[wazuh-manager.service,ActiveState])<>"active"
```

The trigger generates a problem when the latest collected service state is anything other than `active`.

![Wazuh Trigger Configuration](../screenshots/wazuh-trigger-configuration.png)

### Wazuh Indexer

The indexer was assigned a High severity because its unavailability affects the indexing and retrieval of security data.

**Host:** monitoring-server  
**Trigger:** Wazuh Indexer is not running  
**Severity:** High

```text
last(/monitoring-server/systemd.unit.info[wazuh-indexer.service,ActiveState])<>"active"
```

### Wazuh Dashboard

I assigned the dashboard an Average severity because it can become unavailable while the manager continues processing security events.

**Host:** monitoring-server  
**Trigger:** Wazuh Dashboard is not running  
**Severity:** Average

```text
last(/monitoring-server/systemd.unit.info[wazuh-dashboard.service,ActiveState])<>"active"
```

### Wazuh API

The API monitoring script returns `1` when the authenticated API request succeeds and `0` when it fails. I configured the trigger to generate a problem when the returned value is `0`.

**Host:** monitoring-server  
**Trigger:** Wazuh API is unavailable  
**Severity:** High

```text
last(/monitoring-server/wazuh.api.status)=0
```

### Wazuh Agent Connectivity

A running agent service does not necessarily mean that the agent is communicating with the Wazuh Manager. I therefore created separate connectivity triggers for the Ubuntu and Windows agents.

**Ubuntu Agent (001)**

**Host:** monitoring-server  
**Trigger:** Wazuh Ubuntu agent disconnected  
**Severity:** High

```text
last(/monitoring-server/wazuh.agent.status[001])="disconnected"
```

**Windows Agent (002)**

**Host:** monitoring-server  
**Trigger:** Wazuh Windows agent disconnected  
**Severity:** High

```text
last(/monitoring-server/wazuh.agent.status[002])="disconnected"
```

Both triggers check specifically for the `disconnected` state because the monitoring script returns `unknown` when it cannot retrieve the agent status from the API.

This prevents an unsuccessful API request from being reported as an agent disconnection.

### Wazuh Agent Service

In addition to monitoring agent connectivity, I configured a trigger to monitor the local Wazuh agent service on `ubuntu-server`.

**Host:** ubuntu-server  
**Trigger:** Wazuh Agent is not running  
**Severity:** Average

```text
last(/ubuntu-server/systemd.unit.info[wazuh-agent.service,ActiveState])<>"active"
```

On the Windows endpoint, the Wazuh agent service had already been discovered by the Windows monitoring template.

The existing trigger uses the following expression:

```text
min(/windows-endpoint/service.info["WazuhSvc",state],#3)<>0
```

This trigger generates a problem when the last three collected service states are all non-zero, indicating that the service was not running at those checks.

I retained the existing trigger rather than creating a duplicate.

## Verification

After creating the custom triggers, I selected `monitoring-server` and `ubuntu-server` in the trigger filter and filtered by the name `Wazuh`.

All seven custom triggers were enabled and reporting an OK state.

![Configured Wazuh Triggers](../screenshots/wazuh-configured-triggers.png)

No dependencies were configured between the custom Wazuh triggers. As a result, a failure affecting multiple Wazuh components may generate several alerts.

The custom expressions also rely on receiving monitoring data and do not independently detect missing data. Zabbix agent availability is monitored separately through the existing infrastructure triggers.