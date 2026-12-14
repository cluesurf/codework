variable "code" {
  type    = string
  default = "BKY"
}

locals {
  cities = { BKY = "Berkeley" }
  found  = lookup(local.cities, var.code, null)
  city   = local.found != null ? local.found : "unknown"
}

output "city" {
  value = local.city # "Berkeley" for "BKY", "unknown" for "ZZZ"
}
