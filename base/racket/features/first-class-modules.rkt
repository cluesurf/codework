#lang racket

(require racket/unit)

(define-signature codec^
  (encode))

(define-unit dec-codec@
  (import)
  (export codec^)
  (define (encode n) (number->string n 10)))

(define-unit hex-codec@
  (import)
  (export codec^)
  (define (encode n) (number->string n 16)))

(define (run-codec use-hex? n)
  (define chosen@ (if use-hex? hex-codec@ dec-codec@))
  (define-values/invoke-unit chosen@ (import) (export codec^))
  (encode n))

(displayln (run-codec #f 255))
(displayln (run-codec #t 255))
