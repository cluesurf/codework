(defun add-ten-locally (amount)
  (setq amount (+ amount 10))
  amount
)

(setq price 50)
(setq adjusted (add-ten-locally price))
(princ (list adjusted price)) ; (60 50)
