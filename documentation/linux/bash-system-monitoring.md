
# Linux System Monitoring and Bash Automation

## Objective
Created a Bash script to monitor Linux infrastructure and application availability.

## Monitoring Features

1. System uptime using `uptime`.
2. Memory usage using `free`.
3. Root filesystem usage using `df`.
4. Disk usage alert when usage reaches 80%.
5. Docker container availability checks.
6. Application HTTP health check through Nginx.
7. Exit codes to report healthy or unhealthy status.

## Automation

Configured Cron to execute the monitoring script every five minutes.

```cron
*/5 * * * * /usr/bin/bash /home/manoj/linux-infrastructure-lab/scripts/system-monitor.sh >> /home/manoj/linux-infrastructure-lab/logs/system-monitor.log 2>&1
```

## Logging

Monitoring output is appended to:

`logs/system-monitor.log`

Generated log files are excluded from Git using `.gitignore`.

## Failure Testing

- Stopped Nginx and verified HTTP health check failure.
- Stopped the application container and observed an HTTP 502 response.
- Restarted services and verified HTTP 200 recovery.
- Verified script exit codes for healthy and unhealthy states.

## Verification

Checked Cron execution using:

```bash
sudo systemctl status cron
sudo journalctl -u cron --since "10 minutes ago" --no-pager
```

## Skills Practiced

- Linux commands
- Bash scripting
- Docker operations
- HTTP troubleshooting
- Cron scheduling
- Log management
- Git version control
