#lang racket

;; Format Racket source canonically with `raco fmt`:
;;   raco pkg install fmt
;;   raco fmt -i formatter.rkt

(define (greet name)
  (string-append "Hello, " name "!"))

(displayln (greet "Ada"))
