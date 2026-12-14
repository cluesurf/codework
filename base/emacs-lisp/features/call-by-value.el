;;; -*- lexical-binding: t; -*-

(defun add-ten-locally (amount)
  (setq amount (+ amount 10))
  amount)

(let* ((price 50)
       (updated (add-ten-locally price)))
  (princ (format "returned=%d caller-price=%d\n" updated price)))
