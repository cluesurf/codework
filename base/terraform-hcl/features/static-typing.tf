variable "unit_price" {
  type    = number
  default = 15
}

variable "quantity" {
  type    = number
  default = 3
}

locals {
  line_total = var.unit_price * var.quantity
}

output "line_total" {
  value = local.line_total # 45; non-numeric inputs are rejected before plan
}
