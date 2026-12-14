locals {
  base = 10
  next = local.base + 5
  # Reassigning local.base is disallowed; HCL locals are immutable
}

output "values" {
  value = {
    base = local.base
    next = local.next
  }
}
