(set-logic QF_LIA)
(define-fun computeScaled ((a Int) (b Int) (c Int)) Int
  (* (+ a b) c))
(declare-const result Int)
(assert (= result (computeScaled 3 4 5)))
(check-sat)
(get-value (result))
