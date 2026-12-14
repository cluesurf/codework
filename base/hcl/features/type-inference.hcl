locals {
  # Element, list, and sum types are deduced from initializers
  numbers = [1, 2, 3]
  doubled = [for n in local.numbers : n * 2]
  total   = sum(local.doubled)
}

output "total" {
  value = local.total # 12
}
