(defn sum-active []
  (+ 1
     #_(+ 100 200)
     2))

(assert (= (sum-active) 3))
(print (sum-active)) ; => 3
