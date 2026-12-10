# Incident: Spring Boot Application Failed Under systemd

## 1. Incident Summary

The Linux Infrastructure Monitor application failed to start
when deployed as a standalone systemd service.

## 2. Symptoms

- systemd repeatedly attempted to restart the application.
- Java processes appeared and disappeared.
- Application startup failed.
- Docker deployment remained healthy.

## 3. Investigation

Command used:

sudo journalctl -u linux-monitor -n 20 --no-pager

Important log message:

Failed to configure a DataSource:
'url' attribute is not specified.

Reason:

Failed to determine a suitable driver class.

## 4. Root Cause

The standalone systemd service did not receive the
PostgreSQL database configuration.

Docker Compose supplied the database environment
variables, but the systemd service did not.

## 5. Resolution

Stopped the failing systemd service:

sudo systemctl stop linux-monitor

Verified its status:

systemctl status linux-monitor

Expected state: inactive (dead).

Kept the Docker deployment running.

## 6. Lessons Learned

- Check application logs before restarting services.
- Understand environment variables required by applications.
- Avoid running duplicate deployments unintentionally.
- Configure systemd services with their required dependencies.
- Use journalctl to investigate service failures.
