(set-logic ALL)
(define-fun-rec pow2 ((n Int)) Int
  (ite (<= n 0) 1 (* 2 (pow2 (- n 1)))))
(define-fun-rec factorial ((n Int)) Int
  (ite (<= n 1) 1 (* n (factorial (- n 1)))))
(declare-const bigPow Int)
(declare-const bigFact Int)
(assert (= bigPow (pow2 100)))
(assert (= bigFact (factorial 30)))
(check-sat)
(get-value (bigPow bigFact))
