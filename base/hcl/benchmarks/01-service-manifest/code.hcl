defaults {
  name            = "web-api"
  port            = 8080
  replicas        = 1
  memory_limit_mb = 512

  healthcheck {
    path             = "/healthz"
    interval_seconds = 10
    timeout_seconds  = 2
    retries          = 3
  }
}

environment "dev" {
  replicas        = 1
  memory_limit_mb = 512

  healthcheck {
    interval_seconds = 15
  }
}

environment "prod" {
  replicas        = 3
  memory_limit_mb = 2048

  healthcheck {
    interval_seconds = 5
    retries          = 5
  }
}

override "prod_canary" {
  base_environment = "prod"
  replicas         = 5
  port             = 9090
  memory_limit_mb  = 4096

  healthcheck {
    path = "/readyz"
  }
}
