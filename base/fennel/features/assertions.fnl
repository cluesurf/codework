(fn positive-ratio [numerator denominator]
  (assert (> denominator 0) "denominator must be positive")
  (/ numerator denominator))

(print (positive-ratio 10 2))
