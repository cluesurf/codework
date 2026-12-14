;;; -*- lexical-binding: t; -*-
;; Compile to portable Emacs bytecode (.elc) and run on the Emacs VM:
;;   emacs --batch -f batch-byte-compile hello.el
;;   emacs --batch --load hello.elc -f hello

(defun hello ()
  (princ "Hello, Ada!\n"))

(byte-compile 'hello)
(hello)
