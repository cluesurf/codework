#lang racket

(define (dynamic-sequence)
  (define slot 10)
  (define numeric-result (+ slot 5))
  (set! slot "ten")
  (define string-result (string-length slot))
  (list numeric-result string-result))

(displayln (dynamic-sequence))
