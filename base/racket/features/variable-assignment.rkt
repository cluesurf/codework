#lang racket

(define (update-score)
  (define score 10)
  (set! score (+ score 15))
  (set! score 40)
  score)

(displayln (update-score))
