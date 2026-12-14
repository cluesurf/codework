locals {
  packed  = concat([1], [2], [3], [4])
  largest = max(1, 2, 3, 4)
  total   = sum(local.packed)
}

output "result" {
  value = {
    total   = local.total   # 10
    largest = local.largest # 4
  }
}
