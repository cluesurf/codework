;;; -*- lexical-binding: t; -*-

(let ((base 10))
  (defun add-base (x)
    (+ x base)))

(defun call-with-local-base (x)
  (let ((base 100))
    (ignore base)
    (add-base x)))

(princ (format "%d\n" (call-with-local-base 5)))
