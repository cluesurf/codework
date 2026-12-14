module [primes, inspect_primes]

primes : List I64
primes = [2, 3, 5, 7, 11]

inspect_primes : {} -> (U64, I64, I64)
inspect_primes = |{}|
    first = Result.with_default(List.first(primes), 0)
    last = Result.with_default(List.last(primes), 0)
    (List.len(primes), first, last)

expect inspect_primes({}) == (5, 2, 11)
