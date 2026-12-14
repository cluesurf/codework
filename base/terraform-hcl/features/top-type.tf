variable "value" {
  type    = any
  default = 42
}

locals {
  tag = (
    can(tostring(var.value)) && tostring(var.value) == var.value ? "string" :
    can(tobool(var.value)) && tobool(var.value) == var.value ? "bool" :
    can(tonumber(var.value)) ? "number" : "complex"
  )
}

output "tag" {
  value = local.tag
}
