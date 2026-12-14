variable "radius" {
  type    = number
  default = 5
}

locals {
  π           = 3.14159
  δ           = var.radius * var.radius
  circle_area = local.π * local.δ
}

output "circle_area" {
  value = local.circle_area
}
