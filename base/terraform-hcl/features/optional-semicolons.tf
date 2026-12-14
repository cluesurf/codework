variable "a" {
  type    = number
  default = 4
}

variable "b" {
  type    = number
  default = 6
}

locals {
  left     = var.a + 1
  right    = var.b + 1
  sum_pair = local.left + local.right
}
