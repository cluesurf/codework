(defmodule quotation
  (syntax (syntax-0)
   import (level-0))

  (deflocal form '(+ 1 2))
  (deflocal count (size form))
  (deflocal head (car form))

  (print (list form count head (eq head '+))))
