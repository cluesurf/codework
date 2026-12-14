# Doubles the input integer using HCL line comments
variable "n" {
  type    = number
  default = 21
}

locals {
  # Multiply n by 2 (both # and // start line comments in HCL)
  doubled = var.n * 2 // returns 42
}

output "doubled" {
  value = local.doubled
}
