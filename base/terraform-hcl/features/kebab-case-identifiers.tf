variable "gross-amount" {
  type    = number
  default = 100
}

variable "discount-amount" {
  type    = number
  default = 15
}

locals {
  compute-net-total = var.gross-amount - var.discount-amount
}

output "net-total" {
  value = local.compute-net-total # 85
}
