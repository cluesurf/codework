locals {
  gross-amount      = 120
  discount-amount   = 25
  compute-net-total = local.gross-amount - local.discount-amount
}

output "net-total" {
  value = local.compute-net-total # 95
}
