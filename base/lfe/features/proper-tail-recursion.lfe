(defmodule proper-tail-recursion
  (export (sum-to 2) (demo 0)))

(defun sum-to
  ((0 acc) acc)
  ((n acc) (when (> n 0))
   (sum-to (- n 1) (+ acc n))))

(defun demo ()
  (sum-to 100000 0))
