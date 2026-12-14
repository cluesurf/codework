#lang racket

(define (format-price amount #:currency [currency "USD"] #:round-digits [round-digits 2])
  (format "~a ~a" currency (real->decimal-string amount round-digits)))

(displayln (format-price 19.95 #:currency "EUR"))
(with-handlers ([exn:fail:contract? (lambda (e) (displayln (exn-message e)))])
  (format-price 19.95 "EUR"))
