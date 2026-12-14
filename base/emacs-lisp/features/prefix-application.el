;;; -*- lexical-binding: t; -*-

(defun compute-scaled (a b c)
  (* (+ a b) c))

(princ (format "%d\n" (compute-scaled 3 4 5)))
(princ (format "%d\n" (compute-scaled 2 6 3)))
