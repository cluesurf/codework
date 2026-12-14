re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// Pure Sieve of Eratosthenes unit without ambient I/O capabilities.

unit @prime_sieve

type @SieveSummary = record {
  count: int,
  last_prime: int,
  sum: int
}

fn @prime_sieve(%limit: int) -> @SieveSummary {
  if %limit < 2 {
    return @SieveSummary { count: 0, last_prime: 0, sum: 0 }
  }

  %flags = list.fill(%limit + 1, true)
  %flags = list.set(%flags, 0, false)
  %flags = list.set(%flags, 1, false)

  %p = 2
  loop while %p * %p <= %limit {
    if list.get(%flags, %p) == true {
      %m = %p * %p
      loop while %m <= %limit {
        %flags = list.set(%flags, %m, false)
        %m = %m + %p
      }
    }
    %p = %p + 1
  }

  %count = 0
  %last_prime = 0
  %sum = 0
  %n = 2
  loop while %n <= %limit {
    if list.get(%flags, %n) == true {
      %count = %count + 1
      %last_prime = %n
      %sum = %sum + %n
    }
    %n = %n + 1
  }

  return @SieveSummary { count: %count, last_prime: %last_prime, sum: %sum }
}
