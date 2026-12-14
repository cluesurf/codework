(fn add-ten-locally [amount]
  (var updated amount)
  (set updated (+ updated 10))
  updated)

(var price 50)
(local returned (add-ten-locally price))
(print returned price)
