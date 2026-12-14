using { /UnrealEngine.com/Temporary/Diagnostics }

RunPrimeSieve(Limit : int) : void =
    Result := SievePrimes(Limit)
    Print("{Result.Count} {Result.LastPrime} {Result.Total}")
