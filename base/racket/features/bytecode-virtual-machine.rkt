#lang racket/base

;; Compile to portable `.zo` bytecode and run on the Racket VM:
;;   raco make bytecode-virtual-machine.rkt
;;   racket bytecode-virtual-machine.rkt

(define (greeting name)
  (format "Hello, ~a!" name))

(displayln (greeting "Ada"))
