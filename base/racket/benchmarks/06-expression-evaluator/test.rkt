#lang racket

(require "code.rkt")

(define args (current-command-line-arguments))
(when (< (vector-length args) 1)
  (fprintf (current-error-port) "Usage: racket test.rkt <input_file>\n")
  (exit 1))

(define input-path (vector-ref args 0))
(for ([raw (in-list (file->lines input-path))])
  (define line (string-trim raw))
  (when (and (> (string-length line) 0)
             (not (char=? (string-ref line 0) #\#)))
    (displayln (evaluate-line line))))
