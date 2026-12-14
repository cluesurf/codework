variable "meters" {
  type    = string
  default = 5 # implicitly converts number 5 to string "5"
}

locals {
  walk_distance = "${var.meters}m"
}

output "walk_distance" {
  value = local.walk_distance # "5m"
}
