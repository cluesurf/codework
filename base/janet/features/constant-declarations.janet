(def maximum-retries 3)

(defn total-attempts [extra]
  (+ maximum-retries extra))

(print (total-attempts 2)) # 5
