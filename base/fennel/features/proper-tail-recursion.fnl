(fn sum-to [limit accumulator]
  (if (<= limit 0)
      accumulator
      (sum-to (- limit 1) (+ accumulator limit))))

(print (sum-to 100000 0))
