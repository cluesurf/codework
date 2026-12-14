(defn inspect-primes []
  (setv primes [2 3 5 7 11])
  #((len primes) (get primes 0) (get primes -1)))

(print (inspect-primes)) ; => (5, 2, 11)
