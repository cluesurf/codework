(defmodule prefix-application
  (syntax (syntax-0)
   import (level-0)
   export (compute-scaled))

  (defun compute-scaled (a b c)
    (* (+ a b) c))

  (print (compute-scaled 3 4 5)))
