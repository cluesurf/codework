#lang racket

(define (sum-three first second third)
  (+ first second third))

(define numbers '(4 5 6))
(displayln (apply sum-three numbers))
(displayln (apply sum-three '(10 -3 2)))
