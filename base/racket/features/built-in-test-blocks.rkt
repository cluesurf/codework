#lang racket

;; Run inline test submodules with Racket's built-in test runner:
;;   raco test built-in-test-blocks.rkt

(provide add)

(define (add a b)
  (+ a b))

(module+ test
  (require rackunit)
  (check-equal? (add 2 3) 5)
  (check-equal? (add -1 4) 3))
