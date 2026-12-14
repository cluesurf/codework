(def ^:const max-retries 3)

(defn total-attempts [extra]
  (+ max-retries extra))

(println (total-attempts 2)) ; => 5
