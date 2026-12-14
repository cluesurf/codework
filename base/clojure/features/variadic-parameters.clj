(defn sum-all [& values]
  (reduce + 0 values))

(def four-items (sum-all 1 2 3 4))
(def empty-sum (sum-all))

(println four-items) ; => 10
(println empty-sum)  ; => 0
