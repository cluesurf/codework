(import ./code)

(defn main [& args]
  (def raw-limit (get args 1))
  (def n (if raw-limit (or (scan-number raw-limit) 1000000) 1000000))
  (def [count last-prime sum] (code/sieve-primes (math/floor n)))
  (print (string/format "%.0f %.0f %s" count last-prime (string sum))))
