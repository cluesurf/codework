#lang racket

(define (greet name [punctuation "!"])
  (format "Hello, ~a~a" name punctuation))

(displayln (greet "Ada"))
(displayln (greet "Ada" "?"))
