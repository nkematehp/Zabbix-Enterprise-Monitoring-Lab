
#!/bin/bash

API_URL="https://localhost:55000"
CREDENTIALS="/etc/zabbix/scripts/wazuh-api.conf"

TOKEN=$(curl -kfsS --max-time 5 \
    --netrc-file "$CREDENTIALS" \
    -X POST "$API_URL/security/user/authenticate?raw=true" 2>/dev/null)

if [ -z "$TOKEN" ]; then
    echo 0
    exit 0
fi

HTTP_CODE=$(curl -ks --max-time 5 \
    -o /dev/null -w "%{http_code}" \
    -H "Authorization: Bearer $TOKEN" \
    "$API_URL/agents")

if [ "$HTTP_CODE" = "200" ]; then
    echo 1
else
    echo 0
fi
