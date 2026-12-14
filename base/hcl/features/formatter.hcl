# Formatted deterministically with `hclfmt` or `terraform fmt`
variable "name" {
  type    = string
  default = "Ada"
}

locals {
  greeting = "Hello, ${var.name}!"
}

output "greeting" {
  value = local.greeting
}
