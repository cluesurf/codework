(fn sieve-primes [limit]
  (if (< limit 2)
      (values 0 0 0)
      (do
        (local composite {})
        (local bound (math.floor (math.sqrt limit)))
        (for [factor 2 bound]
          (when (not (. composite factor))
            (for [multiple (* factor factor) limit factor]
              (tset composite multiple true))))
        (var count 0)
        (var last-prime 0)
        (var total 0)
        (for [candidate 2 limit]
          (when (not (. composite candidate))
            (set count (+ count 1))
            (set last-prime candidate)
            (set total (+ total candidate))))
        (values count last-prime total))))

{: sieve-primes}
