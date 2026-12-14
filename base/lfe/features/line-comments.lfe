(defmodule line-comments
  (export (double-value 1) (demo 0)))

;; Multiply an integer input by two and return the product.
(defun double-value (n)
  (* 2 n)) ; double the input value

(defun demo ()
  (tuple (double-value 6)
         (double-value -3)))
