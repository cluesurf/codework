(defmodule floating-point
  (syntax (syntax-0)
   import (level-0))

  (defun circle-area (radius)
    (* 3.141592653589793 radius radius))

  (deflocal inf (/ 1.0 0.0))
  (deflocal nan (/ 0.0 0.0))

  (print (list (circle-area 2.5) inf (/= nan nan))))
