#lang racket

(define (odd-squares nums)
  (for/hash ([n (in-list nums)]
             #:when (odd? n))
    (values n (* n n))))

(displayln (odd-squares '(1 2 3 4 5)))
