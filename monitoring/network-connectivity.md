# Network Connectivity Monitoring

I used the ICMP Ping template in Zabbix to monitor network reachability across the three hosts:

- monitoring-server
- ubuntu-server
- windows-endpoint

The template provides the following monitoring items:

| Metric | Description |
|---|---|
| ICMP ping | Checks whether a host responds to ICMP echo requests. |
| ICMP loss | Measures the percentage of lost ICMP packets. |
| ICMP response time | Measures the time taken to receive an ICMP response. |

## Connectivity Verification

Before starting the test, I verified that all three hosts responded to ICMP requests with no packet loss.

![ICMP Latest Data](../screenshots/icmp-latest-data.png)

## Connectivity Failure Testing

I simulated an ICMP reachability failure on `windows-endpoint` by disabling the inbound ICMP firewall rule using PowerShell as Administrator.

```powershell
Disable-NetFirewallRule -Name FPS-ICMP4-ERQ-In
```

This was done to prevent the Windows endpoint from responding to ICMP echo requests without stopping the Zabbix agent service or disconnecting the network interface.

Based on the existing ICMP trigger configuration, the expected problem was:

| Parameter | Value |
|---|---|
| Host | windows-endpoint |
| Problem | Unavailable by ICMP ping |
| Severity | High |
| Trigger condition | Three consecutive failed ICMP checks |

![ICMP Connectivity Problem](../screenshots/icmp-connectivity-problem.png)

## Recovery Testing

To restore ICMP reachability, I re-enabled the firewall rule.

```powershell
Enable-NetFirewallRule -Name FPS-ICMP4-ERQ-In
```

I then checked the ICMP monitoring data and the corresponding problem status in Zabbix.

![ICMP Connectivity Recovery](../screenshots/icmp-connectivity-recovery.png)

The controlled test was performed only on `windows-endpoint`, although normal ICMP reachability was verified across all three hosts.