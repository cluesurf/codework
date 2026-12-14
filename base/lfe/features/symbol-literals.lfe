(defmodule symbol-literals
  (export (same-identity 2) (demo 0)))

(defun same-identity (left right)
  (=:= left right))

(defun demo ()
  (let ((left 'ready)
        (right 'ready)
        (paused 'paused))
    (tuple (same-identity left right)
           (same-identity left paused))))
