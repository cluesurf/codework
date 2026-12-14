(defn make-adder [offset]
  (fn [value]
    (+ value offset)))

(setv add-seven (make-adder 7))
(setv add-ten (make-adder 10))

(print (add-seven 5)) ; => 12
(print (add-ten 5))   ; => 15
