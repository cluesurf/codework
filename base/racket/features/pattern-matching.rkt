#lang racket

(define (classify-score score)
  (match score
    [100 "perfect"]
    [(? (lambda (n) (<= 80 n 99))) "strong"]
    [(? (lambda (n) (<= 60 n 79))) "passing"]
    [_ "retry"]))

(displayln (classify-score 100))
(displayln (classify-score 88))
(displayln (classify-score 65))
(displayln (classify-score 42))
