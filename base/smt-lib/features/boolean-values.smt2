(set-logic QF_LIA)
(define-const isReady Bool true)
(define-const hasError Bool false)
(define-const canProceed Bool (and isReady (not hasError)))
(define-const blocked Bool (or (not isReady) hasError))
; Using Int 1 where Bool is expected is a static sort error
(assert (and canProceed (not blocked)))
(check-sat)
(get-value (canProceed blocked))
