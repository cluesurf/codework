#lang racket

(define (parse-or-default text fallback)
  (with-handlers ([exn:fail? (lambda (_e) fallback)])
    (define parsed (string->number text))
    (if (exact-integer? parsed)
        parsed
        (error 'parse-or-default "not an integer"))))

(displayln (parse-or-default "42" 0))
(displayln (parse-or-default "bad" 0))
