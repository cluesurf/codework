# Inside a module, local.base is resolved strictly from this module's scope
variable "x" {
  type    = number
  default = 5
}

locals {
  base   = 10
  result = var.x + local.base # 15 regardless of any caller's local.base = 100
}

output "result" {
  value = local.result
}
