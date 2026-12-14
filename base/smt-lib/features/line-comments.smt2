; Compute twice the input integer
(set-logic QF_LIA)
(define-fun doubleValue ((n Int)) Int
  (* 2 n)) ; multiply n by 2
(declare-const answer Int)
(assert (= answer (doubleValue 21)))
(check-sat)
(get-value (answer))
