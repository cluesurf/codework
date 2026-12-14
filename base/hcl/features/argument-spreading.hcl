locals {
  numbers = [4, 5, 6]
  # The ... operator expands a tuple into positional function arguments
  largest   = max(local.numbers...)
  formatted = format("%d + %d + %d = %d", concat(local.numbers, [sum(local.numbers)])...)
}

output "spread" {
  value = {
    total     = sum(local.numbers) # 15
    largest   = local.largest      # 6
    formatted = local.formatted    # "4 + 5 + 6 = 15"
  }
}
