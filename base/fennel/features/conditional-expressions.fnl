(fn classify [temperature]
  (local tier
    (if (>= temperature 30) "hot"
        (>= temperature 15) "mild"
        "cold"))
  tier)

(print (classify 32))
(print (classify 20))
(print (classify 5))
