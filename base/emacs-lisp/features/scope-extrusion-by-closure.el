;;; -*- lexical-binding: t; -*-

(defun make-adder (offset)
  (lambda (value)
    (+ value offset)))

(let ((add-seven (make-adder 7))
      (add-ten (make-adder 10)))
  (princ (format "add-seven=%d\n" (funcall add-seven 5)))
  (princ (format "add-ten=%d\n" (funcall add-ten 5))))
