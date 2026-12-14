#lang racket

(define (eval-source source)
  (define expr (read (open-input-string source)))
  (eval expr (make-base-namespace)))

(displayln (eval-source "(* 6 7)"))
(displayln (eval-source "(+ 10 (* 5 2))"))
