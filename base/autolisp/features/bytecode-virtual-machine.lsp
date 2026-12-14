; Compile hello.lsp to portable Fast-Load bytecode (.fas) and execute on VLISP VM
(defun say-hello ()
  (princ "Hello, Ada!\n")
  (princ)
)

; (vlisp-compile 'st "hello.lsp" "hello.fas")
; (load "hello.fas")
(say-hello)
