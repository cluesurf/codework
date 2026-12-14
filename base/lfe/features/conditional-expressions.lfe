(defmodule conditional-expressions
  (export (classify 1) (demo 0)))

(defun classify (temp)
  (let ((tier (cond
                ((>= temp 30) "hot")
                ((>= temp 15) "mild")
                ('true "cold"))))
    tier))

(defun demo ()
  (list (classify 32)
        (classify 20)
        (classify 5)))
