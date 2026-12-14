#lang racket

(define (add-ten-locally amount)
  (set! amount (+ amount 10))
  amount)

(define price 50)
(define updated (add-ten-locally price))
(displayln (list updated price))
