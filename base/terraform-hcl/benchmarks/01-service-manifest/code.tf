variable "environment" {
  type    = string
  default = "dev"

  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be dev or prod"
  }
}

variable "replicas_override" {
  type    = number
  default = null
}

variable "port_override" {
  type    = number
  default = null
}

variable "memory_limit_mb_override" {
  type    = number
  default = null
}

variable "healthcheck_path_override" {
  type    = string
  default = null
}

locals {
  defaults = {
    name            = "web-api"
    port            = 8080
    replicas        = 1
    memory_limit_mb = 512
    healthcheck = {
      path             = "/healthz"
      interval_seconds = 10
      timeout_seconds  = 2
      retries          = 3
    }
  }

  environment_presets = {
    dev = {
      replicas         = 1
      memory_limit_mb  = 512
      interval_seconds = 15
      retries          = 3
    }
    prod = {
      replicas         = 3
      memory_limit_mb  = 2048
      interval_seconds = 5
      retries          = 5
    }
  }

  preset = local.environment_presets[var.environment]

  service_manifest = {
    name            = local.defaults.name
    environment     = var.environment
    port            = coalesce(var.port_override, local.defaults.port)
    replicas        = coalesce(var.replicas_override, local.preset.replicas, local.defaults.replicas)
    memory_limit_mb = coalesce(var.memory_limit_mb_override, local.preset.memory_limit_mb, local.defaults.memory_limit_mb)
    healthcheck = {
      path             = coalesce(var.healthcheck_path_override, local.defaults.healthcheck.path)
      interval_seconds = local.preset.interval_seconds
      timeout_seconds  = local.defaults.healthcheck.timeout_seconds
      retries          = local.preset.retries
    }
  }
}

output "service_manifest" {
  value = local.service_manifest
}
