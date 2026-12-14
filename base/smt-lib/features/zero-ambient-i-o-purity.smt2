(set-logic ALL)
; SMT-LIB terms have no clock, filesystem, or environment primitives
(define-fun-rec trimLeft ((s String)) String
  (ite (str.prefixof " " s) (trimLeft (str.substr s 1 (- (str.len s) 1))) s))
(define-fun-rec trimRight ((s String)) String
  (ite (str.suffixof " " s) (trimRight (str.substr s 0 (- (str.len s) 1))) s))
(define-fun normalize_name ((s String)) String
  (trimRight (trimLeft s)))
(assert (= (normalize_name " Ada ") "Ada"))
(check-sat)
