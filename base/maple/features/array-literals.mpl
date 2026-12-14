# List literals construct ordered sequences directly in source.
InspectPrimes := proc()
    local primes;
    primes := [2, 3, 5, 7, 11];
    return [nops(primes), primes[1], primes[-1]];
end proc:

print(InspectPrimes()); # [5, 2, 11]
