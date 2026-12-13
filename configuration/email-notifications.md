# Email Notification Configuration

I configured email notifications using Gmail to receive alerts without having to constantly check the Zabbix dashboard. Notifications are sent when a problem is detected and when it is resolved.

## Gmail Media Type Configuration

Zabbix provides a predefined Gmail media type, so I did not need to configure the SMTP server manually.

I navigated to **Alerts → Media types → Gmail** and configured the following settings:

| Field | Value |
|---|---|
| Name | Gmail |
| Type | Email |
| Email provider | Gmail |
| Email | Gmail account address |
| Password | Google App Password |
| Message format | HTML |
| Enabled | Yes |

To authenticate with Gmail, I enabled two-step verification on my Google account and generated an App Password named `Zabbix Homelab`. I used this password instead of my regular Gmail password.

After saving the configuration, I used the **Test** option and successfully received a test email.

## Notification Recipient

Under **Users → Users → Admin → Media**, I added Gmail as the notification media for the administrator account.

| Field | Value |
|---|---|
| Type | Gmail |
| Send to | Recipient email address |
| When active | `1-7,00:00-24:00` |
| Severity | Warning, Average, High, Disaster |
| Enabled | Yes |

I excluded the Information and Not classified severities from the recipient's media settings to avoid unnecessary notifications for events such as operating system description changes.

## Trigger Action Configuration

I navigated to **Alerts → Actions → Trigger actions** and created an action named **Infrastructure and Wazuh Email Alerts**.

### Conditions

I restricted the action to the three hosts monitored in the lab.

| Label | Condition |
|---|---|
| A | Host equals monitoring-server |
| B | Host equals windows-endpoint |
| C | Host equals ubuntu-server |

The calculation type was set to **Or**, resulting in the expression `A or B or C`.

This allows the action to apply to problems occurring on any of the three hosts.

### Problem Operations

| Field | Value |
|---|---|
| Operation | Send message |
| Steps | 1–1 |
| Step duration | 0 |
| Send to users | Admin |
| Send to media type | Gmail |
| Custom message | No |

I configured the operation to send a notification when a qualifying problem occurs, without repeated escalation emails.

### Recovery Operations

| Field | Value |
|---|---|
| Operation | Send message |
| Send to users | Admin |
| Send to media type | Gmail |
| Custom message | No |

I used the default Zabbix message templates for both problem and recovery notifications. Update operations were left unconfigured.

## Verification

To test automatic notifications, I stopped the Wazuh agent service on `ubuntu-server`.

```bash
sudo systemctl stop wazuh-agent
```

During the first test, Zabbix detected the problem but failed to deliver the notification. I traced the issue to the recipient media configuration, which had not been saved.

After saving the recipient settings, I repeated the test and received email notifications for both problems:

- Wazuh Agent is not running
- Wazuh Ubuntu agent disconnected

I then restarted the service to test recovery notifications.

```bash
sudo systemctl start wazuh-agent
```

Zabbix detected the recovery of both problems and sent the corresponding recovery emails.

![Zabbix Email Notifications](../screenshots/zabbix-email-notifications.png)

The received emails confirmed that manual test messages, automatic problem notifications and recovery notifications were working.