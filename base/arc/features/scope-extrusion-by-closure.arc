(def make-adder (offset)
  (fn (value) (+ value offset)))

(let add-ten (make-adder 10)
  (prn (add-ten 5)))
