(defmodule stats
  (syntax (syntax-0) import (level-0) export (min-val max-val abs-val))
  (defun min-val (a b) (if (< a b) a b))
  (defun max-val (a b) (if (> a b) a b))
  (defun abs-val (x) (if (< x 0) (- x) x)))

(defmodule main
  (syntax (syntax-0)
   import (level-0 (only (min-val max-val) stats)))

  ; abs-val is not imported and would signal an unbound-name error
  (print (list (min-val 3 7) (max-val 3 7))))
