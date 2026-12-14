# Interpreted directly from source with: terraform apply
locals {
  message = "Hello, Ada!"
}

output "hello" {
  value = local.message
}
