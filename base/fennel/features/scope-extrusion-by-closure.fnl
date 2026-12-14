(fn make-adder [offset]
  (local captured offset)
  (fn [value]
    (+ value captured)))

(local add-seven (make-adder 7))
(local add-ten (make-adder 10))

(print (add-seven 5))
(print (add-ten 5))
