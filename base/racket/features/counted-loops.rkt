#lang racket

(define (sum-squares start end)
  (for/sum ([i (in-range start (+ end 1) 1)])
    (* i i)))

(displayln (sum-squares 1 5))
(displayln (sum-squares 1 3))
