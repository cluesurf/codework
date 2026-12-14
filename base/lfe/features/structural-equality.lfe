(defmodule structural-equality
  (export (make-node 2) (demo 0)))

(defun make-node (label children)
  (tuple 'node label children))

(defun demo ()
  (let ((left (make-node "a" (list 1 2)))
        (right (make-node "a" (list 1 2)))
        (other (make-node "a" (list 1 3))))
    (tuple (=:= left right)
           (=:= left other))))
