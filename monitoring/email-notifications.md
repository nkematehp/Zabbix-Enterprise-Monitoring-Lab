# Email Notification Monitoring

After completing the [email notification configuration](../configuration/email-notifications.md), I tested email delivery for both problem and recovery events.

## Email Delivery Verification

Before performing the controlled failure test, I sent a test email using the Gmail media type in Zabbix.

I successfully received the email, confirming that Zabbix could send messages through Gmail.

## Problem Notification Testing

To generate a monitoring event, I stopped the Wazuh agent service on `ubuntu-server`.

```bash
sudo systemctl stop wazuh-agent
```

Zabbix detected that the service was no longer running and that the Ubuntu agent had disconnected from the Wazuh Manager.

I received email notifications for both problems:

| Problem | Severity |
|---|---|
| Wazuh Agent is not running | Average |
| Wazuh Ubuntu agent disconnected | High |

## Recovery Notification Testing

I restarted the Wazuh agent service to restore normal operation.

```bash
sudo systemctl start wazuh-agent
```

Once the service was running and the agent had reconnected to the manager, Zabbix detected the recovery of both problems and sent the corresponding recovery emails.

## Test Results

| Test | Result |
|---|---|
| Manual email delivery | Successful |
| Service failure notification | Successful |
| Agent disconnection notification | Successful |
| Service recovery notification | Successful |
| Agent connectivity recovery notification | Successful |

![Zabbix Email Notifications](../screenshots/zabbix-email-notifications.png)

The test confirmed that Zabbix could automatically deliver both problem and recovery notifications without requiring me to check the dashboard.