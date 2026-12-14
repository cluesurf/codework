(defmodule short-circuit-logic
  (syntax (syntax-0)
   import (level-0))

  (deflocal probe-count 0)

  (defun safe-divides (divisor dividend)
    (and (/= divisor 0) (= (rem dividend divisor) 0)))

  (defun probe-side-effect ()
    (setq probe-count (+ probe-count 1))
    t)

  (deflocal check-zero (safe-divides 0 10))
  (deflocal check-or (or t (probe-side-effect)))
  (print (list check-zero check-or probe-count)))
