run "dev_defaults" {
  command = plan

  assert {
    condition     = output.service_manifest.name == "web-api"
    error_message = "expected service name web-api"
  }

  assert {
    condition     = output.service_manifest.environment == "dev"
    error_message = "expected dev environment"
  }

  assert {
    condition     = output.service_manifest.replicas == 1
    error_message = "expected 1 dev replica"
  }

  assert {
    condition     = output.service_manifest.port == 8080
    error_message = "expected default port 8080"
  }

  assert {
    condition     = output.service_manifest.memory_limit_mb == 512
    error_message = "expected 512 MB dev memory limit"
  }

  assert {
    condition     = output.service_manifest.healthcheck.path == "/healthz"
    error_message = "expected default healthcheck path"
  }
}

run "prod_preset" {
  command = plan

  variables {
    environment = "prod"
  }

  assert {
    condition     = output.service_manifest.replicas == 3
    error_message = "expected 3 prod replicas"
  }

  assert {
    condition     = output.service_manifest.memory_limit_mb == 2048
    error_message = "expected 2048 MB prod memory limit"
  }

  assert {
    condition     = output.service_manifest.healthcheck.interval_seconds == 5
    error_message = "expected 5s prod healthcheck interval"
  }
}

run "explicit_overrides" {
  command = plan

  variables {
    environment               = "prod"
    replicas_override         = 5
    port_override             = 9090
    memory_limit_mb_override  = 4096
    healthcheck_path_override = "/readyz"
  }

  assert {
    condition     = output.service_manifest.replicas == 5
    error_message = "expected overridden replicas"
  }

  assert {
    condition     = output.service_manifest.port == 9090
    error_message = "expected overridden port"
  }

  assert {
    condition     = output.service_manifest.memory_limit_mb == 4096
    error_message = "expected overridden memory limit"
  }

  assert {
    condition     = output.service_manifest.healthcheck.path == "/readyz"
    error_message = "expected overridden healthcheck path"
  }
}
