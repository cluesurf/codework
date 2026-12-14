#lang racket

(define (build-greeter-class prefix)
  (define dynamic-greeter%
    (class object%
      (init-field name)
      (super-new)
      (define/public (greet)
        (string-append prefix name))))
  dynamic-greeter%)

(define dynamic-greeter (build-greeter-class "hi from "))
(define instance (new dynamic-greeter [name "Ada"]))

(displayln (send instance greet))
(displayln (object-name dynamic-greeter))
