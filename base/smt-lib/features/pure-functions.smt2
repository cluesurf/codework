(set-logic QF_NIA)
; Every SMT-LIB function is mathematically pure with zero side effects
(define-fun squareSum ((a Int) (b Int)) Int
  (+ (* a a) (* b b)))
(declare-const x Int)
(declare-const y Int)
(assert (and (= x 3) (= y 4)))
(assert (= (squareSum x y) (squareSum 3 4)))
(check-sat)
(get-value ((squareSum x y)))
