#lang racket/base

;; Racket CS compiles hot loops to native machine code at runtime:
;;   racket just-in-time-compilation.rkt

(define (sum-step n)
  (let loop ([i 1] [acc 0])
    (if (> i n)
        acc
        (loop (+ i 1) (+ acc i)))))

(displayln (sum-step 100000))
