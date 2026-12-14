#lang typed/racket

(struct circle ([radius : Flonum]) #:transparent)
(struct rectangle ([width : Flonum] [height : Flonum]) #:transparent)
(define-type Shape (U circle rectangle))

(: area (-> Shape Flonum))
(define (area shape)
  (match shape
    [(circle r) (* pi r r)]
    [(rectangle w h) (* w h)]))

(displayln (area (circle 2.0)))
(displayln (area (rectangle 3.0 4.0)))
