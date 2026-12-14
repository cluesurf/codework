;;; -*- lexical-binding: t; -*-

(let* ((form '(+ 2 3))
       (operator (car form))
       (transformed (cons '* (cdr form))))
  (princ (format "head=%S\n" operator))
  (princ (format "transformed=%S result=%d\n"
                 transformed
                 (eval transformed t))))
