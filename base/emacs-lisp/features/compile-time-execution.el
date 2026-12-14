;;; -*- lexical-binding: t; -*-

(eval-and-compile
  (defun factorial (n)
    (if (<= n 1)
        1
      (* n (factorial (1- n))))))

(defconst fact-6 (eval-when-compile (factorial 6)))

(princ (format "%d\n" fact-6))
