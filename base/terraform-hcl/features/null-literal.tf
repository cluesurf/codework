variable "nickname" {
  type    = string
  default = null
}

locals {
  display_name = var.nickname != null ? var.nickname : "guest"
}

output "display_name" {
  value = local.display_name # "guest"
}
