#lang racket/base

;; Package executable and runtime libraries into a standalone bundle:
;;   raco exe -o hello single-static-binary-distribution.rkt
;;   raco distribute dist hello
;;   ./dist/bin/hello

(define (greeting name)
  (format "Hello, ~a!" name))

(displayln (greeting "Ada"))
