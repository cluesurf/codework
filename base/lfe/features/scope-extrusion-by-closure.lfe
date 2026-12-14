(defmodule scope-extrusion-by-closure
  (export (make-adder 1) (demo 0)))

(defun make-adder (offset)
  (lambda (value) (+ value offset)))

(defun demo ()
  (let ((add-seven (make-adder 7))
        (add-ten (make-adder 10)))
    (tuple (funcall add-seven 5)
           (funcall add-ten 5))))
