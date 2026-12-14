(set-logic QF_LIA)
(define-const port Int 8080)
(define-const nextPort Int (+ port 1))
; Redefining (define-const port Int 9090) is rejected as a duplicate symbol
(assert (= nextPort 8081))
(check-sat)
(get-value (port nextPort))
