(set-logic QF_SLIA)
(define-const temp Int 22)
(define-const tier String
  (ite (>= temp 30)
    "hot"
    (ite (>= temp 15) "mild" "cold")))
(assert (= tier "mild"))
(check-sat)
(get-value (tier))
