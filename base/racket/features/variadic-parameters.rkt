#lang racket

(define (sum-all . numbers)
  (apply + numbers))

(displayln (sum-all 1 2 3 4))
(displayln (sum-all))
