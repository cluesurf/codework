(def naturals (iterate inc 1))

(def first-four-evens
  (vec (take 4 (filter even? naturals))))

(assert (= first-four-evens [2 4 6 8]))
