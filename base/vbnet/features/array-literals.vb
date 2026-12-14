Imports System

Module Program
    Function InspectPrimes() As (Integer, Integer, Integer)
        Dim primes As Integer() = {2, 3, 5, 7, 11}
        Return (primes.Length, primes(0), primes(primes.Length - 1))
    End Function

    Sub Main()
        Dim summary = InspectPrimes()
        Console.WriteLine($"({summary.Item1}, {summary.Item2}, {summary.Item3})")
    End Sub
End Module
