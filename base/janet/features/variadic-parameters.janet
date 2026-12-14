(defn sum-all [& values]
  (reduce + 0 values))

(print (sum-all 1 2 3 4)) # 10
(print (sum-all))         # 0
