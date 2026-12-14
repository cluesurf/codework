(set-logic QF_LIA)
(define-const base Int 10)
(define-fun addBase ((x Int)) Int
  (+ x base))
(define-fun caller () Int
  (let ((base 100))
    (addBase 5)))
(declare-const result Int)
(assert (= result (caller)))
(check-sat)
(get-value (result))
