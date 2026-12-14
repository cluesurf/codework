locals {
  squares = {
    for n in [1, 2, 3, 4, 5] : tostring(n) => n * n
    if n % 2 != 0
  }
}

output "squares" {
  value = local.squares # { "1" = 1, "3" = 9, "5" = 25 }
}
