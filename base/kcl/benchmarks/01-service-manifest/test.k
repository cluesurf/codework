import .code

dev = code.dev
prod = code.prod
customProd = code.renderService(code.prod, {
    replicas = 5
    port = 9090
    memoryLimitMb = 4096
    healthcheck = {
        path = "/readyz"
    }
})

assert dev.name == "web-api", "expected web-api name"
assert dev.environment == "dev", "expected dev environment"
assert dev.replicas == 1, "expected 1 dev replica"
assert dev.port == 8080, "expected default port 8080"
assert dev.memoryLimitMb == 512, "expected 512 MB dev memory limit"
assert dev.healthcheck.path == "/healthz", "expected default healthcheck path"
assert dev.healthcheck.intervalSeconds == 15, "expected 15s dev interval"

assert prod.environment == "prod", "expected prod environment"
assert prod.replicas == 3, "expected 3 prod replicas"
assert prod.memoryLimitMb == 2048, "expected 2048 MB prod memory limit"
assert prod.healthcheck.intervalSeconds == 5, "expected 5s prod interval"
assert prod.healthcheck.retries == 5, "expected 5 prod retries"

assert customProd.replicas == 5, "expected overridden replicas"
assert customProd.port == 9090, "expected overridden port"
assert customProd.memoryLimitMb == 4096, "expected overridden memory limit"
assert customProd.healthcheck.path == "/readyz", "expected overridden healthcheck path"
assert customProd.healthcheck.intervalSeconds == 5, "expected preserved prod interval"

status = "pass"
