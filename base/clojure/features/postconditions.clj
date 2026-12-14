(defn abs-val [x]
  {:post [(>= % 0) (or (= % x) (= % (- x)))]}
  (if (neg? x) (- x) x))

(println (abs-val -7)) ; => 7
(println (abs-val 4))  ; => 4
