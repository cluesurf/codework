#lang typed/racket #:with-refinements

(define-type NonZero (Refine [x : Integer] (or (< x 0) (> x 0))))

(: divide (-> Integer NonZero Integer))
(define (divide n d)
  (quotient n d))

(displayln (divide 20 4))
