# Doubles the supplied input integer
variable "n" {
  type    = number
  default = 7
}

locals {
  double_value = 2 * var.n # multiply by 2
}

output "result" {
  value = local.double_value // 14
}
