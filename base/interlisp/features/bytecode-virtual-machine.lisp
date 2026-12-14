(DEFINEQ
  (HELLO (LAMBDA ()
    (PRINT "Hello, Ada!"))))

(* Compile to portable .DCOM bytecode and run on the Interlisp VM *)
(BCOMPL (QUOTE (HELLO.LISP)))
(LOAD (QUOTE HELLO.DCOM))
(HELLO)
