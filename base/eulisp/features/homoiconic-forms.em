(defmodule homoiconic-forms
  (syntax (syntax-0)
   import (level-0 eval))

  (deflocal expr '(+ 2 3))
  (deflocal op (car expr))
  (deflocal transformed (cons '* (cdr expr)))

  (print (list op transformed (eval transformed))))
