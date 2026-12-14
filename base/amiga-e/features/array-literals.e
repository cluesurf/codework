PROC inspectPrimes()
  DEF primes:PTR TO LONG, len
  primes := [2, 3, 5, 7, 11]
  len := ListLen(primes)
ENDPROC len, primes[0], primes[len - 1]
