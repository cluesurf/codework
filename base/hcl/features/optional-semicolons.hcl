variable "a" {
  type    = number
  default = 4
}

variable "b" {
  type    = number
  default = 5
}

locals {
  left  = var.a + 1
  right = var.b + 1
  total = local.left + local.right
}

output "sum_pair" {
  value = local.total # 11
}
