locals {
  port      = 8080
  next_port = local.port + 1
  # Reassigning `port = 9090` in this block is rejected as a duplicate attribute
}

output "ports" {
  value = {
    port      = local.port
    next_port = local.next_port
  }
}
