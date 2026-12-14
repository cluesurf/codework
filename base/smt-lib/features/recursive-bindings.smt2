(set-logic ALL)
(define-fun-rec factorial ((n Int)) Int
  (ite (<= n 1)
    1
    (* n (factorial (- n 1)))))
(declare-const fact5 Int)
(assert (= fact5 (factorial 5)))
(check-sat)
(get-value (fact5))
