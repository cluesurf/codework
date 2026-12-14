#lang racket

;; Interactive Racket REPL session (`racket`):
;;   > (define x 21)
;;   > (* x 2)
;;   42

(define ns (make-base-namespace))
(eval '(define x 21) ns)
(displayln (eval '(* x 2) ns))
