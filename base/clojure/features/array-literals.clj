(defn inspect-primes []
  (let [primes [2 3 5 7 11]]
    [(count primes) (first primes) (peek primes)]))

(let [[size head tail] (inspect-primes)]
  (println [size head tail])) ; => [5 2 11]
