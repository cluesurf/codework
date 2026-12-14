(defmodule lexical-scope
  (syntax (syntax-0)
   import (level-0)
   export (add-base run-caller))

  (deflocal base 10)

  (defun add-base (x)
    (+ x base))

  (defun run-caller ()
    (let ((base 100))
      (add-base 5)))

  (print (run-caller)))
