(defmodule tuples
  (export (demo 0)))

(defun demo ()
  (let* ((pair (tuple "Ada" 1843))
         (first (element 1 pair))
         (second (element 2 pair)))
    (tuple first second)))
