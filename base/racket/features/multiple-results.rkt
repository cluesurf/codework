#lang racket

(define (divmod dividend divisor)
  (values (quotient dividend divisor)
          (remainder dividend divisor)))

(define-values (quot rem) (divmod 17 5))
(displayln (list quot rem))
