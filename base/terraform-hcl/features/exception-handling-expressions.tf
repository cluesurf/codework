variable "text" {
  type    = string
  default = "not-an-int"
}

variable "fallback" {
  type    = number
  default = 42
}

locals {
  parsed = try(tonumber(var.text), var.fallback)
}

output "parsed" {
  value = local.parsed # 42
}
