
#!/bin/bash

URL="${1:-http://localhost:8080}"
LOG_FILE="app_health.log"

HTTP_CODE=$(curl -sS -o /dev/null -w "%{http_code}" --max-time 10 "$URL")
CURL_STATUS=$?

if [ "$CURL_STATUS" -eq 0 ] && [[ "$HTTP_CODE" =~ ^2[0-9][0-9]$ ]]; then
    echo "$(date): Application is UP (HTTP $HTTP_CODE)"
    echo "$(date): UP - HTTP $HTTP_CODE" >> "$LOG_FILE"
else
    echo "$(date): Application is DOWN (HTTP $HTTP_CODE)"
    echo "$(date): DOWN - HTTP $HTTP_CODE" >> "$LOG_FILE"
fi

