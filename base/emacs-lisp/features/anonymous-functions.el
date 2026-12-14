;;; -*- lexical-binding: t; -*-

(defun make-adder (step)
  (lambda (value)
    (+ value step)))

(let ((add-five (make-adder 5)))
  (princ (format "%d\n" (funcall add-five 7)))
  (princ (format "%d\n" (funcall (make-adder 10) 3))))
