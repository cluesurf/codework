#lang racket

(require "code.rkt")

(define args (current-command-line-arguments))
(when (< (vector-length args) 1)
  (fprintf (current-error-port) "Usage: racket test.rkt <input_file> [top_n]\n")
  (exit 1))

(define input-path (vector-ref args 0))
(define top-n
  (if (> (vector-length args) 1)
      (let ([parsed (string->number (vector-ref args 1))])
        (if (and parsed (exact-integer? parsed) (>= parsed 0)) parsed 10))
      10))

(define buf (file->bytes input-path))
(define-values (top total unique) (word-frequencies buf top-n))

(for ([entry (in-list top)])
  (printf "~a ~a\n" (car entry) (cdr entry)))
(printf "total ~a unique ~a\n" total unique)
