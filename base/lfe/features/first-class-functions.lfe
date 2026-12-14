(defmodule first-class-functions
  (export (add-one 1) (square 1) (apply-all 2) (demo 0)))

(defun add-one (x) (+ x 1))

(defun square (x) (* x x))

(defun apply-all (operations value)
  (lists:foldl (lambda (operation acc) (funcall operation acc)) value operations))

(defun demo ()
  (apply-all (list #'add-one/1 #'square/1) 3))
