(defmodule variable-assignment
  (syntax (syntax-0)
   import (level-0)
   export (final-score))

  (defun final-score ()
    (let ((score 10))
      (setq score (+ score 15))
      (setq score 40)
      score))

  (print (final-score)))
