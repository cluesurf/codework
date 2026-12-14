(defn even-squares [limit]
  (vec (for [n (range 1 (inc limit))
             :when (even? n)]
         (* n n))))

(println (even-squares 10)) ; => [4 16 36 64 100]
