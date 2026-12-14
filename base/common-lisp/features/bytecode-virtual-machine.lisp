;; Compile to portable CLISP bytecode (.fas):
;;   clisp -c hello.lisp
;; Execute on the CLISP managed bytecode VM:
;;   clisp hello.fas
(defun hello ()
  (format t "Hello, Ada!~%"))

(hello)
