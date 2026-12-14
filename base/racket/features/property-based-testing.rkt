#lang racket

(require rackcheck
         rackunit)

(define-property reverse-involutive
  ([xs (gen:list (gen:integer-in -100 100))])
  (check-equal? (reverse (reverse xs)) xs))

(check-property
 (make-config #:tests 100)
 reverse-involutive)
