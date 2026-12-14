#lang racket

(define (total-chars words)
  (for/sum ([word words])
    (string-length word)))

(displayln (total-chars '("ant" "bear" "cat")))
(displayln (total-chars '()))
