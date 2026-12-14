; Compile to portable CLISP bytecode (.fas) and run on the CLISP VM:
; clisp -c hello.lisp && clisp hello.fas
(defun hello ()
  (format t "Hello, Ada!~%"))

(hello)
