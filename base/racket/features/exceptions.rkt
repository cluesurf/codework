#lang racket

(define (parse-positive text)
  (define value (string->number text))
  (unless (and (exact-integer? value) (> value 0))
    (error 'parse-positive "expected positive integer, got ~a" text))
  value)

(define (safe-positive text)
  (with-handlers ([exn:fail? (lambda (_e) 0)])
    (parse-positive text)))

(displayln (safe-positive "12"))
(displayln (safe-positive "-4"))
