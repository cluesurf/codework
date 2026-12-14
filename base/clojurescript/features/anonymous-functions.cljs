(defn make-adder [step]
  (fn [x] (+ x step)))

(def add-five (make-adder 5))
(assert (= (add-five 7) 12))
