(defmodule anonymous-functions
  (export (make-adder 1) (demo 0)))

(defun make-adder (step)
  (lambda (value) (+ value step)))

(defun demo ()
  (let ((add-five (make-adder 5))
        (add-ten (make-adder 10)))
    (tuple (funcall add-five 7)
           (funcall add-ten 3))))
