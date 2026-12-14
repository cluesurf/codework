variable "value" {
  type    = number
  default = 120
}

locals {
  low  = 0
  high = 100
  clamped = (
    var.value < local.low ? local.low :
    var.value > local.high ? local.high :
    var.value
  )
}

output "clamped" {
  value = local.clamped # 100
}
