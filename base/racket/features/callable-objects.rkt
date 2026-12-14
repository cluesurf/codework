#lang racket

(struct linear-scale (factor offset)
  #:property prop:procedure
  (lambda (self input)
    (+ (* (linear-scale-factor self) input)
       (linear-scale-offset self))))

(define scale (linear-scale 3 2))
(displayln (scale 5))
(displayln (scale 0))
