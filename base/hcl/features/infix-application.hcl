locals {
  # Built-in binary operators apply in infix position between operands
  divisor  = 3
  dividend = 12
  divides  = (local.dividend % local.divisor) == 0
}

output "divides_result" {
  value = local.divides # true
}
