(def naturals (iterate inc 1))

(defn first-even-naturals [n]
  (vec (take n (filter even? naturals))))

(println (first-even-naturals 4)) ; => [2 4 6 8]
