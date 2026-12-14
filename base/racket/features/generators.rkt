#lang racket

(require racket/generator)

(define (fibonacci)
  (in-generator
   (let loop ([a 0] [b 1])
     (yield a)
     (loop b (+ a b)))))

(define (take-n count seq)
  (for/list ([_ (in-range count)]
             [value seq])
    value))

(displayln (take-n 6 (fibonacci)))
