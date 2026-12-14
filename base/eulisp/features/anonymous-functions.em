(defmodule anonymous-functions
  (syntax (syntax-0)
   import (level-0)
   export (make-adder))

  (defun make-adder (step)
    (lambda (value)
      (+ value step)))

  (deflocal add-five (make-adder 5))
  (print (add-five 7)))
