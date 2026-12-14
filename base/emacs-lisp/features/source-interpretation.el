;;; -*- lexical-binding: t; -*-
;; Execute plain source directly on the interpreter with zero compiled artifacts:
;;   emacs --batch --script hello.el

(defun hello ()
  (princ "Hello, Ada!\n"))

(hello)
