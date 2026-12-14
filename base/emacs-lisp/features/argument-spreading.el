;;; -*- lexical-binding: t; -*-

(defun sum-three (first second third)
  (+ first second third))

(let ((numbers '(4 5 6)))
  (princ (format "%d\n" (apply #'sum-three numbers)))
  (princ (format "%d\n" (apply #'sum-three '(10 -3 2)))))
