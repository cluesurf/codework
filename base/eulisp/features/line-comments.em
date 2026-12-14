(defmodule line-comments
  (syntax (syntax-0)
   import (level-0)
   export (double-value))

  ; Return twice the supplied numeric argument.
  (defun double-value (n)
    (* 2 n)) ; multiply input by 2

  (print (double-value 21)))
