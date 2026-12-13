# Lessons Learned

## Docker Networking

The Zabbix Server container received a different IP address after restarting the monitoring server. Since the local Zabbix agent was configured to accept connections from the previous address, communication failed.

This exposed a limitation in my configuration: relying on dynamically assigned container IP addresses.

## Storage Management

When PostgreSQL failed due to insufficient disk space, I initially considered expanding the virtual disk. However, after inspecting the LVM configuration, I found unused space within the existing volume group.

Extending the logical volume resolved the issue without requiring additional storage.

## Service Troubleshooting

While investigating a Wazuh Manager startup failure, I discovered that a stale PID file referenced a PID that had been reassigned to a Zabbix history poller.

Rather than terminating the unrelated process, I removed the stale PID and socket files and restarted the manager.

This experience taught me to verify process ownership before acting on PID files.