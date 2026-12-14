(defmodule arbitrary-precision-integers
  (export (power 2) (factorial 1) (demo 0)))

(defun power
  ((_ 0) 1)
  ((base exp) (when (> exp 0))
   (* base (power base (- exp 1)))))

(defun factorial
  ((0) 1)
  ((n) (when (> n 0))
   (* n (factorial (- n 1)))))

(defun demo ()
  (tuple (power 2 100)
         (factorial 30)))
