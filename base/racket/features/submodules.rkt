#lang racket

(provide square)

(define (square x)
  (* x x))

(module+ test
  (require rackunit)
  (check-equal? (square 5) 25)
  (check-equal? (square -3) 9))
