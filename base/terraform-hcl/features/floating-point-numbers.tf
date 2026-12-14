variable "radius" {
  type    = number
  default = 2.5
}

locals {
  circle_area = 3.141592653589793 * var.radius * var.radius # ~19.634954084936208
  div_zero    = try(1.0 / 0.0, null)
}

output "circle_area" {
  value = local.circle_area
}
