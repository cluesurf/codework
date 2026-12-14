(defmodule blank-discard-identifier
  (export (second-value 1) (demo 0)))

(defun second-value
  (((tuple _ second))
   second))

(defun demo ()
  (tuple (second-value (tuple 10 42))
         (second-value (tuple "skip" "keep"))))
