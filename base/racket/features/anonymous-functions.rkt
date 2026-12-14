#lang racket

(define (make-adder step)
  (lambda (x) (+ x step)))

(define add-five (make-adder 5))
(displayln (add-five 7))
(displayln ((make-adder 10) 3))
