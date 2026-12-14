(def base 10)

(defn add-base [x]
  (+ x base))

(defn caller []
  (let [base 100]
    (add-base 5)))

(assert (= (caller) 15))
