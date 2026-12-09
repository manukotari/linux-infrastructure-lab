FROM eclipse-temurin:21-jre

WORKDIR /app

RUN useradd -r -u 10001 appuser

COPY target/infrastructure-monitor-1.0.0.jar app.jar

RUN chown -R appuser:appuser /app

USER appuser

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
