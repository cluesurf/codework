#lang racket

(define (compute-scaled a b c)
  (* (+ a b) c))

(displayln (compute-scaled 3 4 5))
(displayln (compute-scaled 2 6 3))
