let inspectPrimes () =
    let primes = [| 2; 3; 5; 7; 11 |]
    (primes.Length, primes[0], primes[primes.Length - 1])

printfn "%A" (inspectPrimes ())
