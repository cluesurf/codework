; Compile to a standalone native executable with OpenLisp or Easy-ISLisp:
; $ eisl -c hello.lsp && cc -O2 hello.c -o hello -leisl
(defun main ()
  (format (standard-output) "Hello, Ada!~%"))

(main)
