
# Incident Report: Nginx Service Outage

## 1. Incident Summary

- Incident: Nginx reverse proxy unavailable.
- Environment: Ubuntu WSL2, Docker Compose.
- Service affected: Nginx.
- Severity: High for application access.

## 2. Impact

The application API became inaccessible through port 80.

The Spring Boot application and PostgreSQL database continued running.

## 3. Root Cause

The Nginx container was intentionally stopped to simulate a service outage.

Command used:

```bash
docker stop linux-monitor-nginx
```

## 4. Diagnosis

Checked the running containers:

```bash
docker compose ps
```

Nginx was missing from the running container list.

Tested the API:

```bash
curl.exe -i http://localhost/api/health
```

Result: Connection refused.

Checked Nginx logs:

```bash
docker logs --tail 20 linux-monitor-nginx
```

The logs showed a normal shutdown.

## 5. Recovery

Restarted the Nginx container:

```bash
docker start linux-monitor-nginx
```

## 6. Verification

Checked application health:

```bash
curl.exe http://localhost/api/health
```

Checked database connectivity:

```bash
curl.exe http://localhost/api/database
```

Expected result: Both endpoints returned status UP.

## 7. Lessons Learned

- Nginx acts as the application entry point.
- A reverse proxy outage affects external application access.
- Backend services can remain healthy during a proxy outage.
- Container status and logs help identify service failures.
