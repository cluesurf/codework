#lang racket

(define probe-count 0)

(define (probe-side-effect)
  (set! probe-count (+ probe-count 1))
  #t)

(define (safe-divides divisor dividend)
  (and (not (= divisor 0))
       (= (remainder dividend divisor) 0)))

(displayln (safe-divides 0 10))
(displayln (or #t (probe-side-effect)))
(displayln probe-count)
