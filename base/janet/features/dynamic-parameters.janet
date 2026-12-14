(setdyn :current-tax 5)

(defn apply-tax [price]
  (+ price (dyn :current-tax 5)))

(print (apply-tax 100)) # 105

(def elevated
  (with-dyns [:current-tax 12]
    (apply-tax 100)))

(print elevated)        # 112
(print (apply-tax 100)) # 105
