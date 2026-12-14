locals {
  even_squares = [
    for n in range(1, 11) : n * n
    if n % 2 == 0
  ]
}

output "even_squares" {
  value = local.even_squares # [4, 16, 36, 64, 100]
}
