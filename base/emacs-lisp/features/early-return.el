;;; -*- lexical-binding: t; -*-
(require 'cl-lib)

(cl-defun first-even (numbers)
  (dolist (n numbers)
    (when (= (% n 2) 0)
      (cl-return-from first-even n)))
  -1)

(princ (format "%d\n" (first-even '(1 3 8 10))))
(princ (format "%d\n" (first-even '(1 3 5))))
