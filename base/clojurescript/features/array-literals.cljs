(let [primes [2 3 5 7 11]
      summary [(count primes) (first primes) (peek primes)]]
  (assert (= summary [5 2 11])))
