(set-logic ALL)
(declare-datatype Shape (
  (Circle (radius Real))
  (Rectangle (width Real) (height Real))))
(define-fun area ((shape Shape)) Real
  (match shape (
    ((Circle r) (* 3.141592653589793 r r))
    ((Rectangle w h) (* w h)))))
(declare-const circleArea Real)
(declare-const rectArea Real)
(assert (= circleArea (area (Circle 2.0))))
(assert (= rectArea (area (Rectangle 3.0 4.0))))
(check-sat)
(get-value (circleArea rectArea))
