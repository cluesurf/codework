schema Healthcheck:
    path: str = "/healthz"
    intervalSeconds: int = 10
    timeoutSeconds: int = 2
    retries: int = 3

schema ServiceManifest:
    name: str = "web-api"
    environment: "dev" | "prod" = "dev"
    port: int = 8080
    replicas: int = 1
    memoryLimitMb: int = 512
    healthcheck: Healthcheck = Healthcheck {}

    check:
        port >= 1 and port <= 65535, "port must be in 1..65535"
        replicas >= 1, "replicas must be at least 1"

dev = ServiceManifest {
    environment = "dev"
    replicas = 1
    memoryLimitMb = 512
    healthcheck.intervalSeconds = 15
}

prod = ServiceManifest {
    environment = "prod"
    replicas = 3
    memoryLimitMb = 2048
    healthcheck.intervalSeconds = 5
    healthcheck.retries = 5
}

renderService = lambda base: ServiceManifest, overrides: {str:any} -> ServiceManifest {
    base | overrides
}
