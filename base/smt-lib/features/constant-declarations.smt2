(set-logic QF_LIA)
(define-const MAX_RETRIES Int 3)
(define-fun totalAttempts ((extra Int)) Int
  (+ MAX_RETRIES extra))
(declare-const attempts Int)
(assert (= attempts (totalAttempts 2)))
(check-sat)
(get-value (attempts))
