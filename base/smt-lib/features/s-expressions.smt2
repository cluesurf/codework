(set-logic ALL)
(define-fun-rec factorial ((n Int)) Int
  (ite (<= n 1)
    1
    (* n (factorial (- n 1)))))
(declare-const result Int)
(assert (= result (factorial 5)))
(check-sat)
(get-value (result))
