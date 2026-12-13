# Host Availability Monitoring

I used the Zabbix agent availability indicators and triggers to monitor communication between the Zabbix Server and the agents running on the three hosts:

- monitoring-server
- ubuntu-server
- windows-endpoint

## Availability Testing

Before starting the test, I confirmed that all three hosts displayed green ZBX availability indicators.

I performed a controlled service interruption on `windows-endpoint` by stopping the Zabbix agent service using PowerShell as Administrator.

```powershell
Stop-Service -Name "Zabbix Agent"
```

The ZBX availability indicator turned red, and Zabbix generated the following problem:

| Parameter | Result |
|---|---|
| Host | windows-endpoint |
| Problem | Windows: Zabbix agent is not available (for 3m) |
| Severity | Average |
| Status | PROBLEM |

![Host Availability Problem](../screenshots/host-availability-problem.png)

## Recovery Testing

To restore agent availability, I started the Zabbix agent service.

```powershell
Start-Service -Name "Zabbix Agent"
```

I then checked the ZBX availability indicator and the corresponding problem status in Zabbix.

![Host Availability Recovery](../screenshots/host-availability-recovery.png)

I performed the test without shutting down the Windows virtual machine or deliberately interrupting its network connection. This allowed me to test agent availability separately from network connectivity.