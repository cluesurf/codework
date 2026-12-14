locals {
  pairs = flatten([
    for x in [1, 2, 3] : [
      for y in [10, 20] : [x, y]
      if (x + y) % 2 == 0
    ]
  ])
}

output "pairs" {
  value = local.pairs # [[2, 10], [2, 20]]
}
