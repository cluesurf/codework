(defmodule expression-oriented-grammar
  (export (parity 1) (demo 0)))

(defun parity (n)
  (let ((label (if (=:= (rem n 2) 0)
                 "even"
                 "odd")))
    label))

(defun demo ()
  (tuple (parity 4)
         (parity 7)))
