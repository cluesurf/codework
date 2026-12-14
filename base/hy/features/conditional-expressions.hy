(defn classify [temperature]
  (setv tier
    (cond
      (>= temperature 30) "hot"
      (>= temperature 15) "mild"
      True "cold"))
  tier)

(print (classify 32)) ; => hot
(print (classify 20)) ; => mild
(print (classify 5))  ; => cold
