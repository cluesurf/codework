#lang racket

(define scale 3)
(define expr `(* ,scale x))

(define ns (make-base-namespace))
(namespace-set-variable-value! 'x 5 #f ns)

(displayln expr)
(displayln (eval expr ns))
