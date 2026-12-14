(defmodule dynamic-scope
  (syntax (syntax-0)
   import (level-0)
   export (scaled with-scale-ten))

  (defglobal scale 2)

  (defun scaled (value)
    (* value (dynamic scale)))

  (defun with-scale-ten (value)
    (dynamic-let ((scale 10))
      (scaled value)))

  (print (list (with-scale-ten 4) (scaled 4))))
