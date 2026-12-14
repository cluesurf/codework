# Canonical spacing and aligned equals enforced by: terraform fmt
variable "name" {
  type    = string
  default = "Ada"
}

locals {
  greet = "Hello, ${var.name}!"
}

output "greeting" {
  value = local.greet
}
