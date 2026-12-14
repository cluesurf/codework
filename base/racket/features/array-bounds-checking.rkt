#lang racket

(define (read-at nums index)
  (vector-ref nums index))

(define nums #(10 20 30))
(displayln (read-at nums 2))
(with-handlers ([exn:fail:contract? (lambda (e) (displayln (exn-message e)))])
  (read-at nums 5))
