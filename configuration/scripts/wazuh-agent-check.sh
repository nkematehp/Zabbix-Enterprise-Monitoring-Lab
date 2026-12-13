
#!/bin/bash

API_URL="https://localhost:55000"
CREDENTIALS="/etc/zabbix/scripts/wazuh-api.conf"
AGENT_ID="$1"

TOKEN=$(curl -kfsS --max-time 5 \
    --netrc-file "$CREDENTIALS" \
    -X POST "$API_URL/security/user/authenticate?raw=true" 2>/dev/null)

if [ -z "$TOKEN" ]; then
    echo "unknown"
    exit 0
fi

STATUS=$(curl -kfsS --max-time 5 \
    -H "Authorization: Bearer $TOKEN" \
    "$API_URL/agents?agents_list=$AGENT_ID" 2>/dev/null |
    jq -r '.data.affected_items[0].status // "unknown"')

echo "${STATUS:-unknown}"
