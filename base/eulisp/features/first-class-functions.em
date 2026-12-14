(defmodule first-class-functions
  (syntax (syntax-0)
   import (level-0))

  (defun add-one (x) (+ x 1))
  (defun square (x) (* x x))

  (deflocal ops (list add-one square))
  (deflocal result (accumulate (lambda (acc fn) (fn acc)) 3 ops))
  (print result))
