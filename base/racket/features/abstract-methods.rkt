#lang racket

(define shape%
  (class object%
    (super-new)
    (abstract area)
    (define/public (summary)
      (format "area=~a" (send this area)))))

(define rectangle%
  (class shape%
    (init-field width height)
    (super-new)
    (define/override (area)
      (* width height))))

(define rect (new rectangle% [width 4.0] [height 5.0]))
(displayln (send rect summary))
(with-handlers ([exn:fail:object? (lambda (e) (displayln (exn-message e)))])
  (new shape%))
