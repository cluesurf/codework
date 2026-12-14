(def ^:dynamic *current-tax* 5)

(defn apply-tax [price]
  (+ price *current-tax*))

(println (apply-tax 100)) ; => 105
(binding [*current-tax* 12]
  (println (apply-tax 100))) ; => 112
(println (apply-tax 100)) ; => 105
