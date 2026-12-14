# Evaluate interactively in: terraform console
# > local.x
# 21
# > local.x * 2
# 42
locals {
  x       = 21
  doubled = local.x * 2
}

output "doubled" {
  value = local.doubled
}
