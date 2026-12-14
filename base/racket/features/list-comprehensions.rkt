#lang racket

(define (even-squares start end)
  (for/list ([n (in-range start (+ end 1))]
             #:when (even? n))
    (* n n)))

(displayln (even-squares 1 10))
