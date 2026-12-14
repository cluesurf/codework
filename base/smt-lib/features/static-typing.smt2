(set-logic QF_LIA)
(define-fun lineTotal ((unitPrice Int) (quantity Int)) Int
  (* unitPrice quantity))
; Passing a String or Bool to lineTotal is rejected during sort checking
(declare-const total Int)
(assert (= total (lineTotal 15 3)))
(check-sat)
(get-value (total))
