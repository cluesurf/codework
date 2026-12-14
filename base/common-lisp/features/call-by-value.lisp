(defun add-ten-locally (amount)
  (setf amount (+ amount 10))
  amount)

(let* ((price 50)
       (updated (add-ten-locally price)))
  (format t "returned=~A caller-price=~A~%" updated price))
