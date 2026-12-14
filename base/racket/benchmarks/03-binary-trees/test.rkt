#lang racket

(require "code.rkt")

(define args (current-command-line-arguments))
(define max-depth
  (if (> (vector-length args) 0)
      (let ([parsed (string->number (vector-ref args 0))])
        (if (and parsed (exact-integer? parsed)) parsed 14))
      14))

(define-values (stretch-depth stretch-check depths effective-max long-lived-check)
  (run-binary-trees max-depth))

(printf "stretch tree of depth ~a\t check: ~a\n" stretch-depth stretch-check)
(for ([entry (in-list depths)])
  (printf "~a\t trees of depth ~a\t check: ~a\n"
          (car entry) (cadr entry) (caddr entry)))
(printf "long lived tree of depth ~a\t check: ~a\n" effective-max long-lived-check)
