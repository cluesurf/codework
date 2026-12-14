# Checked statically with: tflint && terraform validate
variable "flag" {
  type    = bool
  default = true
}

locals {
  # Clean form after removing unused locals and redundant `var.flag == true`
  enabled = var.flag
}

output "enabled" {
  value = local.enabled
}
