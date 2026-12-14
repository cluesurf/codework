#lang racket

(define (derive-version base item)
  (define next (append base (list item)))
  (list base next))

(define base '(1 2 3))
(displayln (derive-version base 4))
