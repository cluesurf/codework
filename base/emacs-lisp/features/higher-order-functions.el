;;; -*- lexical-binding: t; -*-

(defun apply-twice (transform value)
  (funcall transform (funcall transform value)))

(princ (format "%d\n" (apply-twice (lambda (x) (+ x 3)) 4)))
(princ (format "%d\n" (apply-twice (lambda (x) (* x 2)) 3)))
