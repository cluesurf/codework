variable "user" {
  type = object({
    profile = optional(object({
      city = optional(string)
    }))
  })
  default = {}
}

locals {
  city = coalesce(try(var.user.profile.city, null), "unknown")
}

output "city" {
  value = local.city
}
