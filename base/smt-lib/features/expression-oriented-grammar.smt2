(set-logic QF_SLIA)
(define-fun parityLabel ((n Int)) String
  (let ((label (ite (= (mod n 2) 0) "even" "odd")))
    label))
(declare-const result String)
(assert (= result (parityLabel 7)))
(check-sat)
(get-value (result))
