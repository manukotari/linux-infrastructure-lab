package com.linuxlab.monitor.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.lang.management.ManagementFactory;
import java.util.Map;

@RestController
public class MonitoringController {

    @GetMapping("/api/health")
    public Map<String, String> health() {
        return Map.of(
                "status", "UP",
                "application", "Linux Infrastructure Monitor"
        );
    }

    @GetMapping("/api/info")
    public Map<String, String> info() {
        return Map.of(
                "application", "Linux Infrastructure Monitor",
                "version", "1.0.0",
                "environment", System.getProperty("os.name")
        );
    }

    @GetMapping("/api/system")
    public Map<String, Object> system() {

        Runtime runtime = Runtime.getRuntime();

        return Map.of(
                "operatingSystem", System.getProperty("os.name"),
                "osVersion", System.getProperty("os.version"),
                "architecture", System.getProperty("os.arch"),
                "processors", runtime.availableProcessors(),
                "totalMemoryMB", runtime.totalMemory() / (1024 * 1024),
                "freeMemoryMB", runtime.freeMemory() / (1024 * 1024),
                "maxMemoryMB", runtime.maxMemory() / (1024 * 1024),
                "jvmUptimeMs",
                ManagementFactory.getRuntimeMXBean().getUptime()
        );
    }
}
