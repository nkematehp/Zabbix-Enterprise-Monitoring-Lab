# CPU Utilization Monitoring

I used the CPU utilization items and triggers provided by the Zabbix agent templates to monitor CPU usage across all three hosts.

## Trigger Configuration

The Linux monitoring template already provides a high CPU utilization trigger with the following settings:

| Parameter | Value |
|---|---|
| Trigger | Linux: High CPU utilization |
| Threshold | 90% |
| Evaluation period | 5 minutes |
| Severity | Warning |

The trigger condition requires CPU utilization to remain above 90% over a five-minute period.

## CPU Utilization Testing

I performed a controlled stress test on `ubuntu-server` using `stress-ng` to observe how Zabbix records CPU utilization under heavy workloads.

Before starting the test, CPU utilization was approximately 1.59%.

I generated a CPU workload for seven minutes using the following command:

```bash
stress-ng --cpu 1 --cpu-load 100 --timeout 7m
```

During the test, I monitored CPU utilization under **Monitoring → Latest data** and observed an increase to 100%, exceeding the configured threshold of 90%.

## Test Results

Once the stress test ended, CPU utilization returned to normal without manual intervention.

The following values were recorded over the displayed graph period:

| Metric | Recorded value |
|---|---:|
| Minimum utilization | 1.3098% |
| Maximum utilization | 100% |
| Average utilization | 58.276% |
| Final utilization | 1.4136% |

![CPU Utilization Test](../screenshots/cpu-utilization-test.png)

The graph shows the increase in CPU utilization during the stress test and its subsequent return to normal levels, confirming that Zabbix recorded the changes in CPU usage.

The stress test was performed only on `ubuntu-server`, although CPU utilization monitoring is enabled across all three hosts.