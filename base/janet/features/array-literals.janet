(defn inspect-primes []
  (def primes @[2 3 5 7 11])
  [(length primes) (first primes) (last primes)])

(pp (inspect-primes)) # (5 2 11)
