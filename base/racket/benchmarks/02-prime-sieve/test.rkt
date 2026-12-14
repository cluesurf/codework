#lang racket

(require "code.rkt")

(define args (current-command-line-arguments))
(define limit
  (if (> (vector-length args) 0)
      (let ([parsed (string->number (vector-ref args 0))])
        (if (and parsed (exact-integer? parsed) (>= parsed 0))
            parsed
            1000000))
      1000000))

(define-values (count last-prime sum) (sieve-primes limit))
(printf "~a ~a ~a\n" count last-prime sum)
