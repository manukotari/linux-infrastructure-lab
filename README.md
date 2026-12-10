# Linux Infrastructure & Application Operations Lab

A hands-on Linux infrastructure project focused on application deployment, containerization, database integration, reverse proxy configuration, monitoring, automation, and incident troubleshooting.

The project simulates practical infrastructure operations using Ubuntu Linux, Docker, Spring Boot, PostgreSQL, and Nginx.

## Architecture

```text
              Client / Browser
                     |
                     v
              Host Port 80
                     |
                     v
              Nginx Reverse Proxy
                     |
                     v
          Spring Boot Application
                 Port 8080
                     |
                     v
                PostgreSQL
                 Port 5432
```

All three services communicate over a dedicated Docker bridge network.

Only Nginx publishes a host port. The application and database remain accessible internally through Docker networking.

## Technology Stack

| Technology | Purpose |
|---|---|
| Ubuntu 24.04 LTS (WSL2) | Linux environment |
| Java 21 | Application runtime |
| Spring Boot 3.5.9 | Monitoring application |
| PostgreSQL 17 | Database |
| Docker | Containerization |
| Docker Compose | Multi-container deployment |
| Nginx | Reverse proxy |
| Bash | Monitoring automation |
| Cron | Scheduled monitoring |
| systemd | Linux service management |
| Git and GitHub | Version control |

## Implemented Modules

### 1. Linux System Administration

- Practised Linux commands and filesystem navigation.
- Managed processes using `ps`, `top`, and `kill`.
- Inspected CPU, memory, disk, and system uptime.
- Investigated listening ports using `ss`.
- Managed Linux services using `systemctl`.
- Analysed system logs using `journalctl`.

### 2. Spring Boot Application

Developed a Linux Infrastructure Monitor application using Java 21 and Spring Boot.

Available API endpoints:

| Endpoint | Description |
|---|---|
| `/api/health` | Application health |
| `/api/info` | Application information |
| `/api/system` | Operating system and JVM information |
| `/api/database` | PostgreSQL connectivity |

### 3. Docker Containerization

- Created a custom Dockerfile.
- Built and deployed the Spring Boot application.
- Configured a non-root application user with UID 10001.
- Managed container lifecycle and resource usage.
- Inspected container processes, logs, and configuration.
- Practised container failure and recovery scenarios.

### 4. PostgreSQL Integration

- Deployed PostgreSQL using Docker Compose.
- Configured database credentials through environment variables.
- Implemented database health checks.
- Connected Spring Boot to PostgreSQL.
- Configured persistent storage using Docker volumes.
- Verified database connectivity through the application API.

### 5. Nginx Reverse Proxy

- Deployed Nginx as a reverse proxy.
- Forwarded HTTP requests to the Spring Boot application.
- Configured Docker networking between services.
- Verified internal service communication.
- Troubleshot Nginx outages and HTTP 502 responses.

### 6. Bash Monitoring and Cron Automation

Created `scripts/system-monitor.sh` to monitor:

- System uptime.
- Memory usage.
- Disk utilization.
- Docker container availability.
- Application HTTP health.

The script:
- Checks disk usage against an 80% threshold.
- Detects unavailable containers.
- Checks application HTTP responses.
- Reports overall infrastructure health.
- Returns appropriate exit codes.

Configured cron to execute the monitoring script every five minutes and append output to a log file.

### 7. Troubleshooting and Incident Management

Practised controlled failure scenarios and documented findings.

| Incident | Investigation |
|---|---|
| Nginx service outage | Container status, logs, and HTTP connectivity |
| systemd application startup failure | Missing PostgreSQL datasource configuration |
| Docker port conflict | Identifying and removing conflicting containers |
| Application unavailable | HTTP health checks and container logs |
| Application process failure | Process inspection and recovery |

Incident reports are available in the `incidents/` directory.

## Project Structure

```text
linux-infrastructure-lab/
├── app/
│   ├── Dockerfile
│   ├── pom.xml
│   └── src/
├── documentation/
│   ├── architecture/
│   ├── linux/
│   └── troubleshooting/
├── incidents/
├── infrastructure/
│   └── nginx/
├── scripts/
│   └── system-monitor.sh
├── monitoring/
├── screenshots/
├── docker-compose.yml
├── README.md
└── .gitignore
```

## Setup and Deployment

### Prerequisites

- Ubuntu Linux
- Java 21
- Maven
- Docker and Docker Compose
- Git

### 1. Clone the repository

```bash
git clone https://github.com/manukotari/linux-infrastructure-lab.git

cd linux-infrastructure-lab
```

### 2. Configure environment variables

Create a `.env` file in the project root:

```env
POSTGRES_DB=linuxmonitor
POSTGRES_USER=monitoruser
POSTGRES_PASSWORD=replace_with_a_strong_password
```

Keep `.env` private. Never commit database credentials.

### 3. Build the application

```bash
mvn -f app/pom.xml clean package
```

### 4. Start the infrastructure

```bash
docker compose up -d --build
```

### 5. Verify deployment

```bash
docker compose ps
```

Check application health:

```bash
curl http://localhost/api/health
```

Check database connectivity:

```bash
curl http://localhost/api/database
```

### 6. Stop the infrastructure

```bash
docker compose down
```

This preserves the PostgreSQL named volume.

## Useful Docker Commands

```bash
docker compose ps

docker compose logs -f

docker logs linux-monitor-container

docker stats --no-stream

docker exec -it linux-monitor-container sh

docker inspect linux-monitor-container
```

## Learning Outcomes

## Project Screenshots

### Docker Services
![Docker Services](screenshots/docker-services.png)

### API Health Checks
![API Health Checks](screenshots/api-health-checks.png)

### System Monitoring
![System Monitoring](screenshots/system-monitor.png)


Through this project, I practised:

- Linux system and process administration.
- Application deployment and service management.
- Docker containerization and networking.
- PostgreSQL integration and persistent storage.
- Nginx reverse proxy configuration.
- Bash scripting and cron automation.
- Log analysis and incident troubleshooting.
- Git-based project documentation.

## Future Improvements

- AWS EC2 deployment.
- CI/CD pipeline integration.
- Prometheus and Grafana monitoring.
- Kubernetes deployment.
- Centralized log management.

## Repository

GitHub: https://github.com/manukotari/linux-infrastructure-lab

**Project focus:** Linux Administration | Cloud Infrastructure | DevOps | Application Operations
