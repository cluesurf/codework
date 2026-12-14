(defn positive-ratio [numerator denominator]
  (assert (> denominator 0) "denominator must be positive")
  (/ numerator denominator))

(print (positive-ratio 10 2)) ; => 5.0

(try
  (positive-ratio 10 0)
  (except [error AssertionError]
    (print f"assertion failed: {error}")))
