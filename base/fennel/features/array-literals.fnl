(fn inspect-primes []
  (local primes [2 3 5 7 11])
  (values (length primes) (. primes 1) (. primes (length primes))))

(print (inspect-primes))
