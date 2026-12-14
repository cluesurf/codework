;;; -*- lexical-binding: t; -*-

(defun compute-net-total (gross-amount discount-amount)
  (- gross-amount discount-amount))

(princ (format "%d\n" (compute-net-total 100 15)))
(princ (format "%d\n" (compute-net-total 40 0)))
