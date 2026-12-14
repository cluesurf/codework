(defn make-adder [offset]
  (let [captured offset]
    (fn [value]
      (+ value captured))))

(def add-seven (make-adder 7))
(def add-ten (make-adder 10))

(println (add-seven 5)) ; => 12
(println (add-ten 5))   ; => 15
