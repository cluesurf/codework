locals {
  # All HCL local bindings are immutable by default
  base = 10
  next = local.base + 5
  # Derived values replace in-place mutation in declarative HCL
  counter_step_1 = 1
  counter_step_2 = local.counter_step_1 + 1
}

output "values" {
  value = { base = local.base, next = local.next, counter = local.counter_step_2 }
}
