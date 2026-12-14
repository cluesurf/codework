(defmodule mapping-patterns
  (export (handle 1) (demo 0)))

(defun handle
  (((map "type" "click" "x" x)) x)
  ((_) -1))

(defun demo ()
  (tuple (handle (map "type" "click" "x" 42 "y" 9))
         (handle (map "type" "hover" "x" 10))))
