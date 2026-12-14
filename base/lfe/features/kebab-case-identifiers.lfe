(defmodule kebab-case-identifiers
  (export (compute-net-total 2) (demo 0)))

(defun compute-net-total (gross-amount discount-amount)
  (- gross-amount discount-amount))

(defun demo ()
  (tuple (compute-net-total 100 15)
         (compute-net-total 40 0)))
