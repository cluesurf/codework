(defmodule conditional-expressions
  (syntax (syntax-0)
   import (level-0))

  (defun classify-temp (temp)
    (let ((tier (cond ((>= temp 30) "hot")
                      ((>= temp 15) "mild")
                      (t "cold"))))
      tier))

  (print (list (classify-temp 32) (classify-temp 20) (classify-temp 8))))
