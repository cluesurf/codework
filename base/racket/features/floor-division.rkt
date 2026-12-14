#lang racket

(define (floor-div a b)
  (floor (/ a b)))

(displayln (floor-div 7 2))
(displayln (floor-div -7 2))
(displayln (floor-div -7 -2))
(displayln (quotient -7 2))
