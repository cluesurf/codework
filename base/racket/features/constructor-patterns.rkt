#lang racket

(struct circle (radius) #:transparent)
(struct rect (width height) #:transparent)

(define (area shape)
  (match shape
    [(circle r) (* pi r r)]
    [(rect w h) (* w h)]))

(displayln (area (rect 3 4)))
(displayln (area (circle 2)))
