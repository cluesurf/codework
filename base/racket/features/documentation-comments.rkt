#lang at-exp racket

(require scribble/srcdoc
         (for-doc racket/base scribble/manual))

(provide
 (proc-doc/names
  double (-> exact-integer? exact-integer?) (n) ()
  @{Returns twice the integer @racket[n].}))

(define (double n)
  (* n 2))

(displayln (double 6))
