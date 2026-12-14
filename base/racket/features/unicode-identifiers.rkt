#lang racket

(define (circle-area radius)
  (define π 3.14159)
  (define δ (* radius radius))
  (* π δ))

(displayln (circle-area 2))
(displayln (circle-area 1))
