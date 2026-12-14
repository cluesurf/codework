(set-logic ALL)
(declare-datatype Triple ((mk-triple (first Int) (second Int) (third Int))))
(define-fun middle ((triple Triple)) Int
  (match triple (
    ((mk-triple _first y _third) y))))
(declare-const result Int)
(assert (= result (middle (mk-triple 10 20 30))))
(check-sat)
(get-value (result))
