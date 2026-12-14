(defn sum-all [& values]
  (reduce + 0 values))

(assert (= (sum-all 1 2 3 4) 10))
