(defmodule pattern-guards
  (export (compare-pair 1) (demo 0)))

(defun compare-pair
  (((tuple x y)) (when (== x y)) "equal")
  (((tuple x y)) (when (> x y)) "greater")
  (((tuple x y)) (when (< x y)) "less"))

(defun demo ()
  (list (compare-pair (tuple 3 3))
        (compare-pair (tuple 5 2))
        (compare-pair (tuple 1 4))))
