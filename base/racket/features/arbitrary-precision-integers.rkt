#lang racket

(define (factorial n)
  (for/product ([i (in-range 1 (+ n 1))])
    i))

(displayln (expt 2 100))
(displayln (factorial 30))
