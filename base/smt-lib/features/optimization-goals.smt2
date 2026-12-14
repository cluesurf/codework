; Uses the SMT-LIB optimization extension supported by Z3 and OptiMathSAT
(declare-const x Int)
(declare-const y Int)
(assert (and (<= 0 x) (<= x 10) (<= 0 y) (<= y 10)))
(assert (>= (+ x (* 2 y)) 10))
(minimize (+ (* 3 x) (* 4 y)))
(check-sat)
(get-value (x y (+ (* 3 x) (* 4 y))))
