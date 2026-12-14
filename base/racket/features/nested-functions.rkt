#lang racket

(define (hypotenuse width height)
  (define (square value)
    (* value value))
  (sqrt (+ (square width) (square height))))

(displayln (hypotenuse 3.0 4.0))
(displayln (hypotenuse 5.0 12.0))
