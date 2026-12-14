; Analyzed by SMT-LIB LSP servers (e.g., dolmenls) for hover sorts and go-to-definition
(set-logic QF_S)
(define-fun greet ((name String)) String
  (str.++ "Hello, " name "!"))
(declare-const message String)
(assert (= message (greet "Ada")))
(check-sat)
(get-value (message))
