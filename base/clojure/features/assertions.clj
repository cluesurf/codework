(defn positive-ratio [numerator denominator]
  (assert (pos? denominator) "denominator must be positive")
  (/ numerator denominator))

(println (positive-ratio 10 2)) ; => 5
(try
  (positive-ratio 10 0)
  (catch AssertionError err
    (println (.getMessage err))))
