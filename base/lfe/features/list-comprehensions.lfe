(defmodule list-comprehensions
  (export (even-squares 1) (demo 0)))

(defun even-squares (numbers)
  (lc ((<- x numbers)
       (=:= (rem x 2) 0))
    (* x x)))

(defun demo ()
  (even-squares (lists:seq 1 10)))
