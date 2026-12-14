#lang racket

(define/contract (safe-div a b)
  (->i ([a exact-integer?]
        [b exact-integer?])
       #:pre (b) (not (zero? b))
       [result () exact-integer?])
  (quotient a b))

(define (guarded-div a b)
  (if (not (zero? b))
      (safe-div a b)
      #f))

(displayln (guarded-div 10 2))
(with-handlers ([exn:fail:contract? (lambda (e) (displayln (exn-message e)))])
  (safe-div 10 0))
