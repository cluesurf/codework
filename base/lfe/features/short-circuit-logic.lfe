(defmodule short-circuit-logic
  (export (safe-divides 2) (probe-side-effect 1) (demo 0)))

(defun safe-divides (divisor dividend)
  (andalso (=/= divisor 0)
           (=:= (rem dividend divisor) 0)))

(defun probe-side-effect (counter)
  (counters:add counter 1 1)
  'true)

(defun demo ()
  (let* ((counter (counters:new 1 '()))
         (divides (safe-divides 0 10))
         (skipped (orelse 'true (probe-side-effect counter))))
    (tuple divides skipped (counters:get counter 1))))
