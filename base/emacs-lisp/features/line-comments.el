;;; -*- lexical-binding: t; -*-

;; Double an integer value and return the product.
(defun double-value (n)
  (* 2 n)) ; Multiply the argument by 2

(princ (format "%d\n" (double-value 6)))
(princ (format "%d\n" (double-value -3)))
