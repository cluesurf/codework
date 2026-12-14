(defmodule expression-oriented
  (syntax (syntax-0)
   import (level-0))

  (defun parity-label (n)
    (let ((label (if (= (rem n 2) 0) "even" "odd")))
      label))

  (print (parity-label 14))
  (print (parity-label 7)))
