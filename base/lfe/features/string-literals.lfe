(defmodule string-literals
  (export (demo 0)))

(defun demo ()
  (let ((greeting "Hello, \"world\"\n"))
    (tuple greeting
           (length greeting))))
