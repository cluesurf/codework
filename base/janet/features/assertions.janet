(defn positive-ratio [numerator denominator]
  (assert (> denominator 0) "denominator must be positive")
  (/ numerator denominator))

(print (positive-ratio 10 2)) # 5

(def failure
  (try
    (positive-ratio 10 0)
    ([error-message] error-message)))

(print failure) # denominator must be positive
