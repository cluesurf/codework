variable "distance" {
  type    = number
  default = 5
}

locals {
  # HCL implicitly converts numbers to strings in template and string contexts
  walk_distance = format("%sm", var.distance)
  coerced_sum   = "5" + 0
}

output "meters" {
  value = {
    label = local.walk_distance # "5m"
    value = local.coerced_sum   # 5
  }
}
