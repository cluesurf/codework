variable "service" {
  type = object({
    environment     = string
    port            = number
    replicas        = number
    run_as_non_root = bool
    run_as_user     = number
    image_tag       = string
  })

  validation {
    condition     = floor(var.service.port) == var.service.port && var.service.port >= 1 && var.service.port <= 65535
    error_message = "TCP port must be an integer between 1 and 65535"
  }

  validation {
    condition     = var.service.replicas >= 1 && (var.service.environment != "prod" || var.service.replicas >= 2)
    error_message = "prod environment requires at least 2 replicas"
  }

  validation {
    condition     = var.service.run_as_non_root && var.service.run_as_user > 0
    error_message = "container must run as a non-root user with UID greater than 0"
  }

  validation {
    condition     = length(trimspace(var.service.image_tag)) > 0
    error_message = "container image_tag must be non-empty"
  }
}

output "validated_service" {
  value = var.service
}
