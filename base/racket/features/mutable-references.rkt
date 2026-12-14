#lang racket

(define (add-five cell)
  (set-box! cell (+ (unbox cell) 5)))

(define total (box 10))
(add-five total)
(displayln (unbox total))
