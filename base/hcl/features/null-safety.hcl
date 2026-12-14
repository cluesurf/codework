variable "city_code" {
  type    = string
  default = null
}

locals {
  cities = {
    BKY = "Berkeley"
  }
  resolved_bky = coalesce(try(local.cities["BKY"], null), "unknown")
  resolved_zzz = coalesce(try(local.cities["ZZZ"], null), "unknown")
  resolved_var = var.city_code != null ? lookup(local.cities, var.city_code, "unknown") : "unknown"
}

output "cities" {
  value = [local.resolved_bky, local.resolved_zzz, local.resolved_var]
}
