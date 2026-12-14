locals {
  answer     = 42
  consistent = local.answer == 42
  # Declaring answer = 99 in the same module fails validation
}

output "consistent" {
  value = local.consistent # true
}
