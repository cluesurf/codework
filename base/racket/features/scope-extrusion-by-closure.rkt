#lang racket

(define (make-adder offset)
  (lambda (value)
    (+ value offset)))

(define add-seven (make-adder 7))
(define add-ten (make-adder 10))

(displayln (add-seven 5))
(displayln (add-ten 5))
