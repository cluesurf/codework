(defmodule pattern-matching
  (syntax (syntax-0 match)
   import (level-0)
   export (classify-score))

  (defun classify-score (score)
    (match score
      (100 "perfect")
      ((? (lambda (n) (and (>= n 80) (<= n 99)))) "strong")
      ((? (lambda (n) (and (>= n 60) (<= n 79)))) "passing")
      (_ "retry")))

  (print (map classify-score '(100 88 65 42))))
