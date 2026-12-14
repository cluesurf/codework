#lang racket

(define base 10)

(define (add-base x)
  (+ x base))

(define (caller)
  (let ([base 100])
    (add-base 5)))

(displayln (caller))
