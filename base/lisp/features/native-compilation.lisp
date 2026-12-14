; Compile to a standalone native binary with SBCL:
; sbcl --load hello.lisp --eval '(sb-ext:save-lisp-and-die "hello" :toplevel #'\''main :executable t)'
(defun main ()
  (format t "Hello, Ada!~%")
  (finish-output))

(compile 'main)
