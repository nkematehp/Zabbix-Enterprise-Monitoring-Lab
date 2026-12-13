# Wazuh Availability Monitoring

I extended Zabbix to monitor the Wazuh environment, including the Manager, Indexer, Dashboard, REST API, endpoint agent services and agent connectivity.

## Wazuh Service Verification

Before configuring the monitoring items, I checked that the three central Wazuh services were running on `monitoring-server`.

```bash
sudo systemctl is-active wazuh-manager wazuh-indexer wazuh-dashboard
```

I then verified that Zabbix Agent 2 could retrieve their service states using the built-in systemd monitoring key.

```bash
sudo zabbix_agent2 -t 'systemd.unit.info[wazuh-manager.service,ActiveState]'
sudo zabbix_agent2 -t 'systemd.unit.info[wazuh-indexer.service,ActiveState]'
sudo zabbix_agent2 -t 'systemd.unit.info[wazuh-dashboard.service,ActiveState]'
```

All three keys returned `[s|active]`.

![Wazuh Service Verification](../screenshots/wazuh-service-verification.png)

## Wazuh Service Monitoring

I navigated to **Data collection → Hosts → monitoring-server → Items → Create item** and created the following monitoring items:

| Name | Key |
|---|---|
| Wazuh Manager Status | `systemd.unit.info[wazuh-manager.service,ActiveState]` |
| Wazuh Indexer Status | `systemd.unit.info[wazuh-indexer.service,ActiveState]` |
| Wazuh Dashboard Status | `systemd.unit.info[wazuh-dashboard.service,ActiveState]` |

All three items used the following settings:

| Parameter | Value |
|---|---|
| Type | Zabbix agent |
| Type of information | Character |
| Host interface | 192.168.211.156:10050 |
| Update interval | 30s |
| Custom intervals | None |
| History | 31d |
| Enabled | Yes |

Before saving each item, I used **Test → Get value** to confirm that it returned `active`.

![Wazuh Item Configuration](../screenshots/wazuh-item-configuration.png)

## Wazuh API Availability

Rather than checking whether the API port was open, I used authenticated HTTPS requests to verify that the API could respond to requests for agent information.

All API monitoring configurations were performed on `monitoring-server`.

### API Verification

I first checked whether the API was reachable.

```bash
curl -k -s -o /dev/null -w "%{http_code}\n" https://localhost:55000/
```

The API returned HTTP `401`, confirming that it was reachable but required authentication.

I then authenticated using the existing `wazuh-wui` account and retrieved agent information.

```bash
TOKEN=$(curl -k -s -u wazuh-wui -X POST \
"https://localhost:55000/security/user/authenticate?raw=true")

curl -k -s -o /dev/null -w "%{http_code}\n" \
-H "Authorization: Bearer $TOKEN" \
"https://localhost:55000/agents"
```

After entering the API password, the authenticated request returned HTTP `200`.

The existing API credentials were available in the Wazuh Dashboard configuration file:

```text
/usr/share/wazuh-dashboard/data/wazuh/config/wazuh.yml
```

### API Credentials Configuration

I created a restricted directory for the monitoring scripts and API credentials.

```bash
sudo install -d -o root -g zabbix -m 750 /etc/zabbix/scripts
sudo nano /etc/zabbix/scripts/wazuh-api.conf
```

The credentials file uses the following format:

```text
machine localhost
login wazuh-wui
password YOUR_API_PASSWORD
```

I restricted access to the file so that only root and members of the Zabbix group could read it.

```bash
sudo chown root:zabbix /etc/zabbix/scripts/wazuh-api.conf
sudo chmod 640 /etc/zabbix/scripts/wazuh-api.conf
```

The actual credentials file is stored locally and is not included in the repository.

### API Monitoring Script

I created a script to authenticate with the Wazuh API and check whether an authenticated request to the agents endpoint succeeds.

```bash
sudo nano /etc/zabbix/scripts/wazuh-api-check.sh
```

The script is available in [wazuh-api-check.sh](scripts/wazuh-api-check.sh).

After deploying the script, I configured its permissions and tested it as the Zabbix user.

```bash
sudo chown root:zabbix /etc/zabbix/scripts/wazuh-api-check.sh
sudo chmod 750 /etc/zabbix/scripts/wazuh-api-check.sh

sudo -u zabbix /etc/zabbix/scripts/wazuh-api-check.sh
```

The script returns the following values:

| Value | Meaning |
|---|---|
| 1 | Authenticated API request succeeded |
| 0 | Authentication or API request failed |

The test returned `1`.

## Wazuh Agent Service Monitoring

Before configuring the endpoint monitoring items, I checked the registered Wazuh agents from `monitoring-server`.

```bash
sudo /var/ossec/bin/agent_control -l
```

Both endpoint agents were connected.

| Agent ID | Agent Name | Status |
|---|---|---|
| 001 | ubuntu-server | Active |
| 002 | Windows_10_Agent | Active |

I also checked the local Wazuh agent service on `ubuntu-server`.

```bash
sudo systemctl is-active wazuh-agent
```

On `windows-endpoint`, I verified the service using PowerShell.

```powershell
Get-Service -Name WazuhSvc
```

I then created the following monitoring items under their respective hosts in Zabbix:

| Parameter | Ubuntu Server | Windows Endpoint |
|---|---|---|
| Name | Wazuh Agent Status | Wazuh Agent Status |
| Key | `systemd.unit.info[wazuh-agent.service,ActiveState]` | `service.info[WazuhSvc,state]` |
| Type of information | Character | Numeric (unsigned) |
| Host interface | 192.168.211.157:10050 | 192.168.211.158:10050 |
| Expected value | active | 0 |

I used the remaining settings from the central Wazuh service monitoring items and disabled trends for the Windows item.

The Ubuntu monitoring item returned `active`, while the Windows item returned `0`, indicating that both services were running.

## Wazuh Agent Connectivity

A running agent service does not necessarily mean that the agent is communicating with the Wazuh Manager. I therefore configured separate connectivity checks using the Wazuh API.

### Agent Connectivity Script

On `monitoring-server`, I verified that `jq` was installed to process the JSON responses returned by the API.

```bash
jq --version
```

If `jq` is unavailable, it can be installed using:

```bash
sudo apt install jq -y
```

I created a second monitoring script to retrieve the connection status of each Wazuh agent using its registered ID.

```bash
sudo nano /etc/zabbix/scripts/wazuh-agent-check.sh
```

The script is available in [wazuh-agent-check.sh](scripts/wazuh-agent-check.sh).

I configured its permissions and tested both agent IDs as the Zabbix user.

```bash
sudo chown root:zabbix /etc/zabbix/scripts/wazuh-agent-check.sh
sudo chmod 750 /etc/zabbix/scripts/wazuh-agent-check.sh

sudo -u zabbix /etc/zabbix/scripts/wazuh-agent-check.sh 001
sudo -u zabbix /etc/zabbix/scripts/wazuh-agent-check.sh 002
```

Both checks returned `active`.

The script returns `unknown` when it cannot retrieve the agent status. This prevents an API request failure from being mistaken for an agent disconnection.

## Custom Zabbix Monitoring Keys

To make both scripts accessible through Zabbix Agent 2, I configured custom UserParameters on `monitoring-server`.

```bash
sudo nano /etc/zabbix/zabbix_agent2.d/wazuh.conf
```

The UserParameter configuration is available in [wazuh.conf](wazuh.conf).

During configuration, I encountered an agent startup failure caused by duplicate UserParameter definitions. I corrected this by replacing the existing configuration rather than appending duplicate entries.

I restarted the agent and checked its service status.

```bash
sudo systemctl restart zabbix-agent2
sudo systemctl is-active zabbix-agent2
```

I then tested the three custom monitoring keys as the Zabbix user.

```bash
sudo -u zabbix zabbix_agent2 -t wazuh.api.status
sudo -u zabbix zabbix_agent2 -t 'wazuh.agent.status[001]'
sudo -u zabbix zabbix_agent2 -t 'wazuh.agent.status[002]'
```

The keys returned the following values:

```text
wazuh.api.status           [s|1]
wazuh.agent.status[001]     [s|active]
wazuh.agent.status[002]     [s|active]
```

### API and Connectivity Monitoring Items

After verifying the custom keys, I navigated to **Data collection → Hosts → monitoring-server → Items → Create item** and created the following items:

| Name | Key | Type of information |
|---|---|---|
| Wazuh API Status | `wazuh.api.status` | Numeric (unsigned) |
| Wazuh Ubuntu Agent Connectivity | `wazuh.agent.status[001]` | Character |
| Wazuh Windows Agent Connectivity | `wazuh.agent.status[002]` | Character |

I used the remaining settings from the central Wazuh service monitoring items and disabled trends for the API item.

Each item was tested before being saved.

## Monitoring Verification

After completing the configuration, I navigated to **Data collection → Hosts → Items**, cleared the individual host filter and entered `Wazuh` in the Name filter.

All eight manually configured monitoring items were present and enabled.

![Wazuh Monitoring Items](../screenshots/wazuh-monitoring-items.png)

The additional Windows Wazuh service item was automatically created through the Windows services discovery rule.

I then navigated to **Monitoring → Latest data**, selected all three hosts and filtered by `Wazuh`.

| Host | Monitoring Item | Latest Value |
|---|---|---|
| monitoring-server | Wazuh Manager Status | active |
| monitoring-server | Wazuh Indexer Status | active |
| monitoring-server | Wazuh Dashboard Status | active |
| monitoring-server | Wazuh API Status | 1 |
| ubuntu-server | Wazuh Agent Status | active |
| windows-endpoint | Wazuh Agent Status | 0 |
| monitoring-server | Wazuh Ubuntu Agent Connectivity | active |
| monitoring-server | Wazuh Windows Agent Connectivity | active |

![Wazuh Latest Data](../screenshots/wazuh-latest-data.png)

All eight manually configured items returned their expected operational values, confirming that Zabbix was collecting data from the Wazuh environment.

## Security Considerations

- API credentials are stored locally with restricted permissions and are not included in the repository.
- The existing `wazuh-wui` account was used for this lab. A dedicated least-privilege API account is recommended for production monitoring.
- TLS certificate verification is disabled for the local API requests. Production environments should use trusted certificates with certificate verification enabled.