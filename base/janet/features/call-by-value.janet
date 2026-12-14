(defn add-ten-locally [amount]
  (var local-amount amount)
  (set local-amount (+ local-amount 10))
  local-amount)

(var price 50)
(def updated (add-ten-locally price))

(printf "returned=%d caller-price=%d" updated price) # returned=60 caller-price=50
