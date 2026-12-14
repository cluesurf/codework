Function InspectPrimes() As Integer()
  Var primes() As Integer = Array(2, 3, 5, 7, 11)
  Return Array(primes.Count, primes(0), primes(primes.LastIndex))
End Function
