#lang racket

(define (sum-to n [acc 0])
  (if (= n 0)
      acc
      (sum-to (- n 1) (+ acc n))))

(displayln (sum-to 100000 0))
