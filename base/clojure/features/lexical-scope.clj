(let [base 10]
  (defn add-base [x]
    (+ x base)))

(defn caller []
  (let [base 100]
    (add-base 5)))

(println (caller)) ; => 15
