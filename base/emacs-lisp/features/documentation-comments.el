;;; -*- lexical-binding: t; -*-

(defun double (n)
  "Return N multiplied by 2.

Argument N is a number; returns the doubled value."
  (* n 2))

(princ (format "%s\n" (documentation 'double)))
(princ (format "%d\n" (double 6)))
