load(":code.bzl", "render_service")

def assert_eq(label, actual, expected):
    if actual != expected:
        fail(label + ": expected " + repr(expected) + ", got " + repr(actual))

dev = render_service("dev")
prod = render_service("prod")
custom_prod = render_service(
    "prod",
    {
        "replicas": 5,
        "port": 9090,
        "memory_limit_mb": 4096,
        "healthcheck": {"path": "/readyz"},
    },
)

assert_eq("dev.name", dev["name"], "web-api")
assert_eq("dev.environment", dev["environment"], "dev")
assert_eq("dev.replicas", dev["replicas"], 1)
assert_eq("dev.port", dev["port"], 8080)
assert_eq("dev.memory_limit_mb", dev["memory_limit_mb"], 512)
assert_eq("dev.healthcheck.path", dev["healthcheck"]["path"], "/healthz")
assert_eq("dev.healthcheck.interval_seconds", dev["healthcheck"]["interval_seconds"], 15)
assert_eq("dev.healthcheck.timeout_seconds", dev["healthcheck"]["timeout_seconds"], 2)

assert_eq("prod.environment", prod["environment"], "prod")
assert_eq("prod.replicas", prod["replicas"], 3)
assert_eq("prod.memory_limit_mb", prod["memory_limit_mb"], 2048)
assert_eq("prod.healthcheck.interval_seconds", prod["healthcheck"]["interval_seconds"], 5)
assert_eq("prod.healthcheck.retries", prod["healthcheck"]["retries"], 5)

assert_eq("custom.replicas", custom_prod["replicas"], 5)
assert_eq("custom.port", custom_prod["port"], 9090)
assert_eq("custom.memory_limit_mb", custom_prod["memory_limit_mb"], 4096)
assert_eq("custom.healthcheck.path", custom_prod["healthcheck"]["path"], "/readyz")
assert_eq("custom.healthcheck.interval_seconds", custom_prod["healthcheck"]["interval_seconds"], 5)

print("pass")
