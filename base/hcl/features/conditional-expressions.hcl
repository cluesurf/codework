variable "temp" {
  type    = number
  default = 22
}

locals {
  tier = var.temp >= 30 ? "hot" : (var.temp >= 15 ? "mild" : "cold")
}

output "tier" {
  value = local.tier # "mild"
}
