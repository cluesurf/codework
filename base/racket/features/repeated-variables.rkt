#lang racket

(define (same-pair? pair)
  (match pair
    [(list x x) #t]
    [_ #f]))

(displayln (same-pair? '(7 7)))
(displayln (same-pair? '(7 8)))
