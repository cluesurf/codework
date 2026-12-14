(defmodule boolean-values
  (syntax (syntax-0)
   import (level-0))

  (deflocal is-ready t)
  (deflocal has-error ())
  (deflocal can-run (and is-ready (not has-error)))
  (deflocal failed (or (not is-ready) has-error))
  ; Any non-() value like 1 is truthy in Lisp conditionals
  (deflocal int-truthy (if 1 t ()))

  (print (list can-run failed int-truthy)))
