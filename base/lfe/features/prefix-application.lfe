(defmodule prefix-application
  (export (compute-scaled 3) (demo 0)))

(defun compute-scaled (a b c)
  (* (+ a b) c))

(defun demo ()
  (tuple (compute-scaled 3 4 5)
         (compute-scaled 2 6 3)))
