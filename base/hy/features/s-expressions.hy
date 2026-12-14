(defn factorial [number]
  (if (<= number 1)
    1
    (* number (factorial (- number 1)))))

(print (factorial 5)) ; => 120
(print (factorial 0)) ; => 1
