(defmodule sequence-patterns
  (export (ends-sum 1) (demo 0)))

(defun ends-sum
  (('()) 0)
  (((list only)) only)
  (((cons first rest)) (+ first (lists:last rest))))

(defun demo ()
  (list (ends-sum '(10 20 30 5))
        (ends-sum '(9))
        (ends-sum '())))
