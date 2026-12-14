#lang racket

(define semver-pattern #px"^[0-9]+\\.[0-9]+\\.[0-9]+$")

(define (matches? text)
  (regexp-match? semver-pattern text))

(displayln (matches? "1.4.2"))
(displayln (matches? "v1.4"))
