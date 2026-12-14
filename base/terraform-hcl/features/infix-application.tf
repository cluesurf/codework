locals {
  divisor  = 3
  dividend = 12
  divides  = (local.dividend % local.divisor) == 0
}

output "divides" {
  value = local.divides # true
}
