#lang racket

(define (parity n)
  (define label
    (if (even? n)
        "even"
        "odd"))
  label)

(displayln (parity 4))
(displayln (parity 7))
