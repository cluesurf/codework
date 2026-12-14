(defmodule wildcard-patterns
  (export (middle 1) (demo 0)))

(defun middle
  (((tuple _ y _)) y))

(defun demo ()
  (tuple (middle (tuple 1 42 9))
         (middle (tuple "a" "b" "c"))))
