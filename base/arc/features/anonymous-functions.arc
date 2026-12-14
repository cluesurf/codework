(def make-adder (step)
  (fn (value) (+ value step)))

(let add-five (make-adder 5)
  (prn (add-five 7)))
