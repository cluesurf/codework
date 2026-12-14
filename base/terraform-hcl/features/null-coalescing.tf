variable "timeout" {
  type    = number
  default = null
}

locals {
  from_null = coalesce(var.timeout, 30) # 30
  from_zero = coalesce(0, 30)           # 0 preserved
}

output "timeouts" {
  value = {
    from_null = local.from_null
    from_zero = local.from_zero
  }
}
