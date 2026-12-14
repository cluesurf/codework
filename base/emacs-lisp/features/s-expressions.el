;;; -*- lexical-binding: t; -*-

(defun factorial (n)
  (if (<= n 1)
      1
    (* n (factorial (- n 1)))))

(princ (format "%d\n" (factorial 5)))
(princ (format "%d\n" (factorial 0)))
