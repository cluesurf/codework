#lang racket

(define secret-counter%
  (class object%
    (super-new)
    (define count 0)
    (define/public (next)
      (set! count (+ count 1))
      count)))

(define counter (new secret-counter%))
(displayln (send counter next))
(displayln (send counter next))
(with-handlers ([exn:fail:object? (lambda (e) (displayln (exn-message e)))])
  (dynamic-get-field 'count counter))
