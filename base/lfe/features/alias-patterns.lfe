(defmodule alias-patterns
  (export (inspect 1) (demo 0)))

(defun inspect
  (((= whole (tuple x y)))
   (tuple (+ x y) whole)))

(defun demo ()
  (tuple (inspect (tuple 3 7))
         (inspect (tuple 0 5))))
