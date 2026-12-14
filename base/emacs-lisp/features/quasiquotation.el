;;; -*- lexical-binding: t; -*-

(let* ((scale 3)
       (form `(* ,scale x)))
  (princ (format "form=%S\n" form))
  (princ (format "eval=%d\n" (eval form '((x . 5))))))
