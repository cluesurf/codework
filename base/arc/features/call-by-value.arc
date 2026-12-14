(def add-ten-locally (amount)
  (= amount (+ amount 10))
  amount)

(let price 50
  (prn (add-ten-locally price))
  (prn price))
