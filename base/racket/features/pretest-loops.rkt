#lang racket

(define (halvings n)
  (do ([current n (quotient current 2)]
       [steps 0 (+ steps 1)])
      ((<= current 1) steps)))

(displayln (halvings 16))
(displayln (halvings 1))
