;;; -*- lexical-binding: t; -*-
;; Compile ahead-of-time to native machine code (.eln via libgccjit):
;;   emacs --batch -f batch-native-compile hello.el
;;   emacs --batch --load hello.eln -f hello

(defun hello ()
  (princ "Hello, Ada!\n"))

(when (and (fboundp 'native-comp-available-p)
           (native-comp-available-p))
  (native-compile #'hello))

(hello)
