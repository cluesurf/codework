#lang racket

(define timestamped-mixin
  (mixin () ()
    (super-new)
    (define/public (tag text)
      (format "[2026] ~a" text))))

(define note% (timestamped-mixin object%))
(define alert% (timestamped-mixin object%))

(displayln (send (new note%) tag "hello"))
(displayln (send (new alert%) tag "disk"))
