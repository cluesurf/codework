; Run directly with an SMT-LIB interpreter: z3 hello.smt2 or cvc5 hello.smt2
(set-logic QF_S)
(define-const message String (str.++ "Hello, " "Ada!"))
(assert (= message "Hello, Ada!"))
(check-sat)
(echo "Hello, Ada!")
