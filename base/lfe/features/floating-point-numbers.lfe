(defmodule floating-point-numbers
  (export (circle-area 1) (safe-divide 2) (demo 0)))

(defun circle-area (radius)
  (* 3.141592653589793 radius radius))

;; BEAM enforces finite IEEE-754 doubles, raising badarith for Inf or NaN.
(defun safe-divide (a b)
  (try
    (tuple 'ok (/ a b))
    (catch
      ((tuple 'error 'badarith _) (tuple 'error 'badarith)))))

(defun demo ()
  (tuple (circle-area 2.5)
         (safe-divide 1.0 0.0)
         (safe-divide 0.0 0.0)))
