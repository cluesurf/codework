#lang racket

(require ffi/unsafe
         ffi/vector)

(define small (s8vector 127))
(define port (u16vector 65535))
(define counter (s64vector 1000000000000))

(displayln (list (s8vector-ref small 0) (ctype-sizeof _int8)))
(displayln (list (u16vector-ref port 0) (ctype-sizeof _uint16)))
(displayln (list (s64vector-ref counter 0) (ctype-sizeof _int64)))
