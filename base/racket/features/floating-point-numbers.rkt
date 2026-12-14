#lang racket

(define (circle-area radius)
  (* 3.141592653589793 radius radius))

(define pos-inf (/ 1.0 0.0))
(define not-a-num (/ 0.0 0.0))

(displayln (circle-area 2.5))
(displayln pos-inf)
(displayln (list (nan? not-a-num) (= not-a-num not-a-num)))
