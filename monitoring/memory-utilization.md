# Memory Utilization Monitoring

I used the memory utilization items and triggers provided by the Zabbix agent templates to monitor memory usage across all three hosts.

## Trigger Configuration

The Linux monitoring template already provides a high memory utilization trigger with the following settings:

| Parameter | Value |
|---|---|
| Trigger | Linux: High memory utilization |
| Threshold | 90% |
| Evaluation period | 5 minutes |
| Severity | Average |

The trigger condition requires memory utilization to remain above 90% over a five-minute period.

## Memory Utilization Testing

I performed a controlled memory stress test on `ubuntu-server` using `stress-ng`.

Before starting the test, I checked the system memory using:

```bash
free -h
```

The following values were recorded:

| Metric | Value |
|---|---|
| Total RAM | 921 MiB |
| Used RAM | 265 MiB |
| Available RAM | 486 MiB |
| Swap used | 43 MiB |

Based on the available memory, I selected a workload of 400 MiB to increase memory utilization while limiting pressure on the system.

```bash
stress-ng --vm 1 --vm-bytes 400M --vm-keep --timeout 7m
```

During the test, I monitored memory utilization under **Monitoring → Latest data**.

## Test Results

The workload was configured to terminate automatically after seven minutes. I used the memory utilization graph to observe changes in memory usage before, during and after the test.

![Memory Utilization Test](../screenshots/memory-utilization-test.png)

The stress test was performed only on `ubuntu-server`, although memory utilization monitoring is enabled across all three hosts.