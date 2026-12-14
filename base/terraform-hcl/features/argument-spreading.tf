locals {
  numbers   = [4, 5, 6]
  formatted = format("%d + %d + %d", local.numbers...)
  total     = sum(local.numbers)
}

output "summary" {
  value = {
    formatted = local.formatted
    total     = local.total # 15
  }
}
