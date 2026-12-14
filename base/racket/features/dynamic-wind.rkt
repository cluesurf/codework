#lang racket

(define (demo-dynamic-wind reenter?)
  (define events '())
  (define (record! tag)
    (set! events (append events (list tag))))
  (define saved #f)
  (define resumed? #f)
  (dynamic-wind
   (lambda () (record! "enter"))
   (lambda ()
     (call/cc (lambda (k) (set! saved k) (record! "body")))
     (when resumed? (record! "resume")))
   (lambda () (record! "exit")))
  (when (and reenter? (not resumed?))
    (set! resumed? #t)
    (saved (void)))
  events)

(displayln (demo-dynamic-wind #f))
(displayln (demo-dynamic-wind #t))
