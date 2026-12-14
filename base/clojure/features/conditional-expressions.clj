(defn classify [temperature]
  (let [tier (cond
               (>= temperature 30) "hot"
               (>= temperature 15) "mild"
               :else "cold")]
    tier))

(println (classify 32)) ; => hot
(println (classify 20)) ; => mild
(println (classify 5))  ; => cold
