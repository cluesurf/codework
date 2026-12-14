(defmodule s-expressions
  (export (factorial 1) (demo 0)))

(defun factorial (n)
  (if (=< n 1)
    1
    (* n (factorial (- n 1)))))

(defun demo ()
  (tuple (factorial 5)
         (factorial 0)))
