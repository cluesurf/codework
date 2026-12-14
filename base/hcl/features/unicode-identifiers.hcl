variable "radius" {
  type    = number
  default = 3
}

locals {
  π           = 3.14159
  δ           = var.radius * var.radius
  circle_area = local.π * local.δ
}

output "area" {
  value = local.circle_area # 28.27431
}
