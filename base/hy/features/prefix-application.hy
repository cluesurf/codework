(defn compute-scaled [first second factor]
  (* (+ first second) factor))

(print (compute-scaled 3 4 5)) ; => 35
(print (compute-scaled 2 6 3)) ; => 24
