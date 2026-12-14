; Compile ISLISP forms into portable bytecode and run on the ISLISP VM:
; $ openlisp -compile hello.lsp -o hello.lap
; $ openlisp -load hello.lap
(defun greet ()
  (format (standard-output) "Hello, Ada!~%"))

(greet)
