(def even-squares
  (vec (for [n (range 1 11)
             :when (even? n)]
         (* n n))))

(assert (= even-squares [4 16 36 64 100]))
