#lang racket

(define (apply-twice fn value)
  (fn (fn value)))

(displayln (apply-twice (lambda (x) (+ x 3)) 4))
(displayln (apply-twice (lambda (x) (* x 2)) 3))
