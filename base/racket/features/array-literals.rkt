#lang racket

(define (inspect-primes)
  (define primes #(2 3 5 7 11))
  (define count (vector-length primes))
  (list count
        (vector-ref primes 0)
        (vector-ref primes (- count 1))))

(displayln (inspect-primes))
