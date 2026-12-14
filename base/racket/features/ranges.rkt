#lang racket

(define (sum-even-range start stop step)
  (for/sum ([n (in-range start (+ stop 1) step)])
    n))

(displayln (sum-even-range 2 10 2))
