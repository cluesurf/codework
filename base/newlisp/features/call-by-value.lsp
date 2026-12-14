(define (add-ten-locally amount)
  (set 'amount (+ amount 10))
  amount)

(set 'price 50)
(set 'updated (add-ten-locally price))
(println (list updated price))
