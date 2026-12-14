;;; -*- lexical-binding: t; -*-

(defun eval-source (source)
  (eval (car (read-from-string source)) t))

(let ((expression (concat "(* " "6" " 7)")))
  (princ (format "%s -> %d\n" expression (eval-source expression)))
  (princ (format "(+ 10 (* 5 2)) -> %d\n" (eval-source "(+ 10 (* 5 2))"))))
