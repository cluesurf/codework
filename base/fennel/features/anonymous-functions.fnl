(fn make-adder [step]
  (fn [value]
    (+ value step)))

(local add-five (make-adder 5))
(print (add-five 7))
(print ((make-adder 10) 3))
