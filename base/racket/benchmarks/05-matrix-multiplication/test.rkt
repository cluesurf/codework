#lang racket

(require "code.rkt")

(define (fmt x)
  (real->decimal-string (if (< (abs x) 1e-12) 0.0 x) 6))

(define args (current-command-line-arguments))
(when (< (vector-length args) 1)
  (fprintf (current-error-port) "Usage: racket test.rkt <input_file>\n")
  (exit 1))

(define input-path (vector-ref args 0))
(define-values (n trace-sum total-sum c00 cmid clast)
  (multiply-matrices (file->string input-path)))

(printf "size ~a\n" n)
(printf "trace ~a\n" (fmt trace-sum))
(printf "sum ~a\n" (fmt total-sum))
(printf "corners ~a ~a ~a\n" (fmt c00) (fmt cmid) (fmt clast))
