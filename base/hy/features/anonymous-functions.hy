(defn make-adder [step]
  (fn [value]
    (+ value step)))

(setv add-five (make-adder 5))
(print (add-five 7))         ; => 12
(print ((make-adder 10) 3))  ; => 13
