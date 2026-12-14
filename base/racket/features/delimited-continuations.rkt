#lang racket

(require racket/control)

(define result
  (reset
    (+ 10 (shift k (+ (k 3) (k 5))))))

(displayln result)
