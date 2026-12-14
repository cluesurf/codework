#lang racket

(define base 10)
(define next (+ base 5))

; Explicit mutable state is isolated inside a box cell.
(define counter (box 0))
(set-box! counter (+ (unbox counter) 1))
(set-box! counter (+ (unbox counter) 1))

(displayln (list base next (unbox counter)))
