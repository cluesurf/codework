(defn factorial [n]
  (if (<= n 1)
    1
    (* n (factorial (dec n)))))

(println (factorial 5)) ; => 120
(println (factorial 0)) ; => 1
