locals {
  # HCL evaluates numbers with 512-bit big.Float precision (~154 decimal digits)
  one_seventh = 1 / 7
  sqrt_two    = pow(2, 0.5)
  combined    = format("%.50f", local.one_seventh + local.sqrt_two)
}

output "high_precision" {
  value = local.combined
}
