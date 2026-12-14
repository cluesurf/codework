locals {
  port      = 8080
  next_port = local.port + 1
  # Declaring port = 9090 again triggers a duplicate local error
}

output "next_port" {
  value = local.next_port # 8081
}
