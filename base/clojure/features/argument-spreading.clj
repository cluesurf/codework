(defn sum-three [first-val second-val third-val]
  (+ first-val second-val third-val))

(def numbers [4 5 6])

(println (apply sum-three numbers))   ; => 15
(println (apply sum-three [10 -3 2])) ; => 9
