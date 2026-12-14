#lang racket

(define (compare-pair x y)
  (match (list x y)
    [(list a b) #:when (= a b) "equal"]
    [(list a b) #:when (> a b) "greater"]
    [(list _ _) "less"]))

(displayln (compare-pair 3 3))
(displayln (compare-pair 5 2))
(displayln (compare-pair 1 4))
