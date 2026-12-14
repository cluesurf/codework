#lang racket

(define (middle triple)
  (match triple
    [(list _ y _) y]))

(displayln (middle '(1 42 9)))
(displayln (middle '("a" "b" "c")))
