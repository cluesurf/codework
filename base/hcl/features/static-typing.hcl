variable "unit_price" {
  type    = number
  default = 15
}

variable "quantity" {
  type    = number
  default = 3
}

locals {
  # Verified against numeric variable types before evaluation
  line_total = var.unit_price * var.quantity
}

output "line_total" {
  value = local.line_total # 45
}
