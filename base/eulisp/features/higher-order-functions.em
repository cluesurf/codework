(defmodule higher-order-functions
  (syntax (syntax-0)
   import (level-0)
   export (apply-twice))

  (defun apply-twice (fn value)
    (fn (fn value)))

  (print (apply-twice (lambda (x) (+ x 3)) 4)))
