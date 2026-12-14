(let [temp 22
      tier (cond
             (>= temp 30) "hot"
             (>= temp 15) "mild"
             :else "cold")]
  (assert (= tier "mild")))
