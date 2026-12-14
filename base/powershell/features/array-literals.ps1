function Get-PrimeSummary {
    $primes = @(2, 3, 5, 7, 11)
    return @($primes.Length, $primes[0], $primes[-1])
}

(Get-PrimeSummary) -join ', '
