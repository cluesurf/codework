#lang racket

(define (block-scope-demo)
  (define total 10)
  (define inner-total
    (let ([total 25])
      total))
  (list inner-total total))

(displayln (block-scope-demo))
