(set-logic QF_LIA)
(define-const base Int 10)
(define-const next Int (+ base 5))
; SMT-LIB bindings are immutable; state updates introduce new SSA constants
(define-const counter0 Int 0)
(define-const counter1 Int (+ counter0 1))
(define-const counter2 Int (+ counter1 1))
(assert (and (= next 15) (= counter2 2)))
(check-sat)
