# terraform-ls provides hover type info and go-to-definition for variables and locals
variable "name" {
  type        = string
  description = "Recipient name for greeting"
  default     = "Ada"
}

locals {
  greet = "Hello, ${var.name}!"
}

output "greeting" {
  value = local.greet
}
