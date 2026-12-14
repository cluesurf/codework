#lang racket

(define mask-a #b1100)
(define mask-b #b1010)

(define and-bits (bitwise-and mask-a mask-b))
(define or-bits (bitwise-ior mask-a mask-b))
(define xor-bits (bitwise-xor mask-a mask-b))
(define not-4bit (bitwise-and (bitwise-not mask-a) #b1111))

(displayln (list and-bits or-bits xor-bits not-4bit))
