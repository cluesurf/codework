#lang racket

(define middle '(2 3 4))
(define expanded `(1 ,@middle 5))
(define empty-splice `(1 ,@'() 5))

(displayln expanded)
(displayln empty-splice)
