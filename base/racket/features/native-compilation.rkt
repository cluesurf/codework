#lang racket/base

;; Compile into a standalone native executable:
;;   raco exe -o hello native-compilation.rkt
;;   ./hello

(define (greeting name)
  (format "Hello, ~a!" name))

(displayln (greeting "Ada"))
