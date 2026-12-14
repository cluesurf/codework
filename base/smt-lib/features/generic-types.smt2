(set-logic ALL)
(declare-datatype List (par (T) (
  (nil)
  (cons (head T) (tail (List T))))))
; Monomorphic specializations over the parametric List sort
(define-fun firstOrDefaultInt ((items (List Int)) (fallback Int)) Int
  (match items ((nil fallback) ((cons h _t) h))))
(define-fun firstOrDefaultStr ((items (List String)) (fallback String)) String
  (match items ((nil fallback) ((cons h _t) h))))
(assert (= (firstOrDefaultInt (cons 10 (cons 20 nil)) 0) 10))
(assert (= (firstOrDefaultStr (as nil (List String)) "none") "none"))
(check-sat)
