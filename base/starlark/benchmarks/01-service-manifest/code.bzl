DEFAULTS = {
    "name": "web-api",
    "port": 8080,
    "replicas": 1,
    "memory_limit_mb": 512,
    "healthcheck": {
        "path": "/healthz",
        "interval_seconds": 10,
        "timeout_seconds": 2,
        "retries": 3,
    },
}

PRESETS = {
    "dev": {
        "environment": "dev",
        "replicas": 1,
        "memory_limit_mb": 512,
        "healthcheck": {
            "interval_seconds": 15,
        },
    },
    "prod": {
        "environment": "prod",
        "replicas": 3,
        "memory_limit_mb": 2048,
        "healthcheck": {
            "interval_seconds": 5,
            "retries": 5,
        },
    },
}

def render_service(environment = "dev", overrides = None):
    if environment not in PRESETS:
        fail("unknown environment: " + str(environment))

    preset = PRESETS[environment]
    extra = overrides if overrides != None else {}

    merged = dict(DEFAULTS)
    merged.update(preset)
    merged.update(extra)

    healthcheck = dict(DEFAULTS["healthcheck"])
    if "healthcheck" in preset:
        healthcheck.update(preset["healthcheck"])
    if "healthcheck" in extra:
        healthcheck.update(extra["healthcheck"])
    merged["healthcheck"] = healthcheck

    return merged
