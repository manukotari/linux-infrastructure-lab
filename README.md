# Linux Infrastructure & Application Operations Lab

## Overview

A hands-on infrastructure engineering project focused on
Linux administration, application deployment, containerization,
security, monitoring, and troubleshooting.

## Technology Stack

- Ubuntu Linux (WSL)
- Java and Spring Boot
- PostgreSQL
- Docker and Docker Compose
- Nginx
- Bash
- Git and GitHub

## Project Modules

1. Linux System Administration
2. Application Deployment
3. Docker Containerization
4. Reverse Proxy Configuration
5. Database Management
6. Security and Access Control
7. Monitoring and Logging
8. Troubleshooting and Incident Management
9. Infrastructure Automation

## Project Status

Phase 1: Repository and environment setup.



## Linux Service Management with systemd

Configured and deployed the Spring Boot application as a Linux system service.

### Tasks Completed

- Created a custom systemd service: `linux-monitor.service`.
- Managed application lifecycle using `systemctl`.
- Enabled automatic service startup.
- Monitored application logs using `journalctl`.
- Identified and resolved a TCP port 8080 conflict.
- Verified application health using Spring Boot Actuator.

### Service Details

| Component | Configuration |
|---|---|
| Service Name | linux-monitor |
| Application | Linux Infrastructure Monitor |
| Java Version | 21 |
| Port | 8080 |
| Service Manager | systemd |
| Status | Active and Running |

### Useful Commands

```bash
sudo systemctl start linux-monitor
sudo systemctl stop linux-monitor
sudo systemctl restart linux-monitor
sudo systemctl status linux-monitor
sudo journalctl -u linux-monitor -f
```
