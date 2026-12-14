(defmodule quotation
  (export (demo 0)))

(defun demo ()
  (let ((form (quote (+ 1 2))))
    (tuple form
           (length form)
           (car form))))
