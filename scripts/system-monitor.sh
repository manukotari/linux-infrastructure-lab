
#!/bin/bash

ERRORS=0

echo "================================"
echo " Linux Infrastructure Monitor"
echo "================================"

echo
echo "1. System uptime"
uptime

echo
echo "2. Memory usage"
free -h

echo
echo "3. Disk usage"
df -h /

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Current disk usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge 80 ]; then
    echo "WARNING: Disk usage is above 80%!"
    ERRORS=$((ERRORS + 1))
else
    echo "OK: Disk usage is within limits."
fi

echo
echo "4. Docker container health"

CONTAINERS=("linux-monitor-nginx" "linux-monitor-container" "linux-monitor-db")

for CONTAINER in "${CONTAINERS[@]}"; do
    if docker ps --format '{{.Names}}' | grep -qx "$CONTAINER"; then
        echo "OK: $CONTAINER is running"
    else
        echo "WARNING: $CONTAINER is not running"
        ERRORS=$((ERRORS + 1))
    fi
done

echo
echo "5. Application HTTP health"

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 http://localhost/api/health)

if [ "$HTTP_STATUS" -eq 200 ]; then
    echo "OK: Application is responding. HTTP $HTTP_STATUS"
else
    echo "WARNING: Application health check failed. HTTP $HTTP_STATUS"
    ERRORS=$((ERRORS + 1))
fi

echo
echo "================================"
echo "Monitoring completed."
echo "================================"

if [ "$ERRORS" -eq 0 ]; then
    echo "OVERALL STATUS: HEALTHY"
    exit 0
else
    echo "OVERALL STATUS: UNHEALTHY"
    echo "Total issues detected: $ERRORS"
    exit 1
fi
