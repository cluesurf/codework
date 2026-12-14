(defmodule quasiquotation
  (syntax (syntax-0)
   import (level-0 eval))

  (deflocal scale 3)
  (deflocal form `(* ,scale x))
  (deflocal fn (eval `(lambda (x) ,form)))

  (print (list form (fn 5))))
