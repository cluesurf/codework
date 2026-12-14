(defn make-adder [step]
  (fn [x] (+ x step)))

(def add-five (make-adder 5))

(println (add-five 7))        ; => 12
(println ((make-adder 10) 3)) ; => 13
