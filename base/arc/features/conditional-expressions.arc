(def classify-temp (temp)
  (let tier (if (>= temp 30) "hot"
                (>= temp 15) "mild"
                "cold")
    tier))

(prn (classify-temp 22))
