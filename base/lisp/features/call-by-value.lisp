(defun add-ten-locally (amount)
  (setf amount (+ amount 10))
  amount)

(let* ((price 50)
       (updated (add-ten-locally price)))
  (list updated price))
