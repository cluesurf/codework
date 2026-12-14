(set-logic ALL)
(declare-datatype Shape (
  (Circle (radius Real))
  (Rect (width Real) (height Real))))
(define-fun area ((shape Shape)) Real
  (match shape (
    ((Circle r) (* 3.141592653589793 r r))
    ((Rect w h) (* w h)))))
(declare-const a1 Real)
(declare-const a2 Real)
(assert (and (= a1 (area (Circle 1.0))) (= a2 (area (Rect 4.0 5.0)))))
(check-sat)
(get-value (a1 a2))
