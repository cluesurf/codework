(defmodule call-by-value
  (export (add-ten-locally 1) (demo 0)))

(defun add-ten-locally (amount)
  (let ((amount (+ amount 10)))
    amount))

(defun demo ()
  (let* ((price 50)
         (updated (add-ten-locally price)))
    (tuple updated price)))
