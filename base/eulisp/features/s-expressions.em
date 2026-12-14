(defmodule s-expressions
  (syntax (syntax-0)
   import (level-0)
   export (factorial))

  (defun factorial (n)
    (if (<= n 1)
        1
        (* n (factorial (- n 1)))))

  (print (factorial 5)))
