#lang racket

(require ffi/unsafe)

(define libc (ffi-lib #f))
(define c-abs (get-ffi-obj "abs" libc (_fun _int32 -> _int32)))

(displayln (c-abs -42))
(displayln (c-abs 17))
