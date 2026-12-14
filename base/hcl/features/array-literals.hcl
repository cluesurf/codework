locals {
  primes = [2, 3, 5, 7, 11]
  stats = [
    length(local.primes),
    local.primes[0],
    local.primes[length(local.primes) - 1],
  ]
}

output "prime_stats" {
  value = local.stats # [5, 2, 11]
}
