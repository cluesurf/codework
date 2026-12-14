using System;

namespace Demo;

class Program
{
    static (int count, int first, int last) InspectPrimes()
    {
        int[5] primes = .(2, 3, 5, 7, 11);
        return (primes.Count, primes[0], primes[primes.Count - 1]);
    }

    public static void Main()
    {
        let (count, first, last) = InspectPrimes();
        Console.WriteLine("({}, {}, {})", count, first, last); // (5, 2, 11)
    }
}
