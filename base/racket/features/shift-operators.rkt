#lang racket

(define left-shifted (arithmetic-shift 3 2))
(define arith-right (arithmetic-shift -16 -2))
(define logical-right-32
  (arithmetic-shift (bitwise-and -16 #xFFFFFFFF) -2))

(displayln (list left-shifted arith-right logical-right-32))
