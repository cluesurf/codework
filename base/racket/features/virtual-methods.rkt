#lang racket

(define animal%
  (class object%
    (super-new)
    (define/public (sound) "...")))

(define dog%
  (class animal%
    (super-new)
    (define/override (sound) "woof")))

(define cat%
  (class animal%
    (super-new)
    (define/override (sound) "meow")))

(define animals (list (new dog%) (new cat%)))
(displayln (map (lambda (animal) (send animal sound)) animals))
