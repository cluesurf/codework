using System;

static (int Length, int First, int Last) InspectPrimes()
{
    int[] primes = [2, 3, 5, 7, 11];
    return (primes.Length, primes[0], primes[^1]);
}

Console.WriteLine(InspectPrimes());
