(set-logic ALL)
(declare-datatype Shape (
  (Circle (radius Real))
  (Rect (width Real) (height Real))))
(define-fun area ((shape Shape)) Real
  (match shape (
    ((Circle r) (* 3.141592653589793 r r))
    ((Rect w h) (* w h)))))
(assert (= (area (Rect 3.0 4.0)) 12.0))
(assert (is-Circle (Circle 2.0)))
(check-sat)
