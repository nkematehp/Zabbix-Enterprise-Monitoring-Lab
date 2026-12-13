 # Recommendations

## Docker Network Configuration

Assign a static IP address to the Zabbix Server container or configure the local Zabbix agent to accept connections from a dedicated Docker subnet. This would prevent communication failures caused by container IP address changes after a restart.

## API Security

Use a dedicated Wazuh API account with only the permissions required for monitoring. The current monitoring scripts should also use proper TLS certificate verification instead of bypassing certificate validation.

## Trigger Dependencies

Configure dependencies between related Wazuh triggers to reduce unnecessary alerts. For example, API unavailability caused by a Wazuh Manager failure could be treated as a dependent problem rather than generating a separate notification.

## Monitoring Server Redundancy

Zabbix and Wazuh currently run on the same server. A failure of this server could make both platforms unavailable.

Hosting Zabbix on a separate server would reduce this dependency and allow it to monitor the availability of the Wazuh server independently.

## Database Backups

Schedule regular backups of the PostgreSQL database to protect Zabbix configurations and monitoring history against data loss.