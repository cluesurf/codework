(defn add-ten-locally [amount]
  (setv amount (+ amount 10))
  amount)

(setv price 50)
(setv adjusted (add-ten-locally price))
(print adjusted price) ; => 60 50
