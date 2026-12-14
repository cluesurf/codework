(defmodule pattern-matching
  (export (classify-score 1) (demo 0)))

(defun classify-score
  ((100) "perfect")
  ((n) (when (>= n 80) (=< n 99)) "strong")
  ((n) (when (>= n 60) (=< n 79)) "passing")
  ((_) "retry"))

(defun demo ()
  (list (classify-score 100)
        (classify-score 88)
        (classify-score 65)
        (classify-score 42)))
