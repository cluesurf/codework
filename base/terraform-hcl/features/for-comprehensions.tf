locals {
  pairs = flatten([
    for x in [1, 2, 3] : [
      for y in [10, 20] : { x = x, y = y }
      if (x + y) % 2 == 0
    ]
  ])
}

output "pairs" {
  value = local.pairs # [{ x = 2, y = 10 }, { x = 2, y = 20 }]
}
