(defn sum-even-range [start end step]
  (reduce + 0 (range start (inc end) step)))

(def even-values (vec (range 2 11 2)))

(println even-values)               ; => [2 4 6 8 10]
(println (sum-even-range 2 10 2))   ; => 30
