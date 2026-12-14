locals {
  primes = [2, 3, 5, 7, 11]
  count  = length(local.primes)
  first  = local.primes[0]
  last   = local.primes[local.count - 1]
}

output "summary" {
  value = [local.count, local.first, local.last] # [5, 2, 11]
}
