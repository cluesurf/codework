(defmodule higher-order-functions
  (export (apply-twice 2) (demo 0)))

(defun apply-twice (transform value)
  (funcall transform (funcall transform value)))

(defun demo ()
  (tuple (apply-twice (lambda (x) (+ x 3)) 4)
         (apply-twice (lambda (x) (* x 2)) 3)))
