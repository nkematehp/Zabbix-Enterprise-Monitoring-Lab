# Wazuh Availability Monitoring

After completing the [Wazuh monitoring configuration](../configuration/wazuh-availability.md), I performed controlled failure tests to verify that Zabbix could detect Wazuh service interruptions and agent disconnections.

## Availability Verification

Before starting the tests, I verified that the monitoring items on `monitoring-server` were returning the expected values.

| Monitoring item | Status |
|---|---|
| Wazuh Manager | active |
| Wazuh Indexer | active |
| Wazuh Dashboard | active |
| Wazuh API | Available (1) |
| Ubuntu Agent Connectivity | active |
| Windows Agent Connectivity | active |

![Wazuh Latest Data](../screenshots/wazuh-latest-data.png)

## Wazuh Manager and API Failure Testing

I stopped the Wazuh Manager service on `monitoring-server` to simulate a service failure.

```bash
sudo systemctl stop wazuh-manager
```

I then monitored the problem events under **Monitoring → Problems**.

Zabbix generated the following alerts:

| Problem | Severity | Status |
|---|---|---|
| Wazuh Manager is not running | High | PROBLEM |
| Wazuh API is unavailable | High | PROBLEM |

![Wazuh Availability Problem](../screenshots/wazuh-availability-problem.png)

Zabbix detected both the manager service interruption and the resulting API unavailability while remaining operational.

## Recovery Testing

I started the Wazuh Manager service to restore normal operation.

```bash
sudo systemctl start wazuh-manager
```

I checked the service status using:

```bash
sudo systemctl is-active wazuh-manager
```

I then monitored the corresponding problem events in Zabbix to check whether both problems were resolved.

![Wazuh Availability Recovery](../screenshots/wazuh-availability-recovery.png)

## Wazuh Agent Availability Testing

During [email notification testing](email-notifications.md), I also tested Wazuh agent availability by stopping the agent service on `ubuntu-server`.

```bash
sudo systemctl stop wazuh-agent
```

Zabbix detected the following problems:

| Problem | Severity |
|---|---|
| Wazuh Agent is not running | Average |
| Wazuh Ubuntu agent disconnected | High |

I restored the agent service using:

```bash
sudo systemctl start wazuh-agent
```

I successfully received email notifications for both problem and recovery events.

![Wazuh Agent Problem and Recovery Notifications](../screenshots/zabbix-email-notifications.png)

The tests covered the Wazuh Manager, the resulting API unavailability and the Ubuntu agent. The Wazuh Indexer, Dashboard and Windows agent were monitored but were not subjected to individual failure tests.