(defmodule proper-tail-recursion
  (syntax (syntax-0)
   import (level-0)
   export (sum-to))

  (defun sum-to (n acc)
    (if (<= n 0)
        acc
        (sum-to (- n 1) (+ acc n))))

  (print (sum-to 100000 0)))
