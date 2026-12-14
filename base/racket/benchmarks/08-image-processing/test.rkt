#lang racket

(require "code.rkt")

(define args (current-command-line-arguments))
(when (< (vector-length args) 4)
  (fprintf (current-error-port) "Usage: racket test.rkt <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n")
  (exit 1))

(define input-ppm (vector-ref args 0))
(define output-pgm (vector-ref args 1))
(define out-w (inexact->exact (string->number (vector-ref args 2))))
(define out-h (inexact->exact (string->number (vector-ref args 3))))
(define workers
  (if (> (vector-length args) 4)
      (max 1 (inexact->exact (or (string->number (vector-ref args 4)) 1)))
      1))

(define raw (file->bytes input-ppm))
(define-values (out-bytes actual-min actual-max mean actual-sum)
  (process-image raw out-w out-h workers))

(define header (string->bytes/latin-1 (format "P5\n~a ~a\n255\n" out-w out-h)))
(void
 (call-with-output-file output-pgm
   #:exists 'replace
   (lambda (port)
     (write-bytes header port)
     (write-bytes out-bytes port))))

(printf "dimensions ~ax~a min ~a max ~a mean ~a sum ~a\n"
        out-w out-h actual-min actual-max (real->decimal-string mean 4) actual-sum)
