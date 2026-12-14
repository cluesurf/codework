(defmodule big-integers
  (syntax (syntax-0)
   import (level-0))

  (defun pow-int (base exp)
    (if (= exp 0) 1 (* base (pow-int base (- exp 1)))))

  (defun factorial (n)
    (if (<= n 1) 1 (* n (factorial (- n 1)))))

  (print (pow-int 2 100))
  (print (factorial 30)))
