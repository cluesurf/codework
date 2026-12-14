-- List literals construct ordered homogeneous sequences directly in source.
let primes
    : List Natural
    = [ 2, 3, 5, 7, 11 ]

let inspectPrimes =
      { length = List/length Natural primes
      , first = List/head Natural primes
      , last = List/last Natural primes
      }

let _ = assert : inspectPrimes === { length = 5, first = Some 2, last = Some 11 }

in  inspectPrimes
