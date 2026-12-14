(import (chezscheme))

(define (load-libc)
  (or (guard (condition (else #f)) (load-shared-object "libc.dylib") #t)
      (guard (condition (else #f)) (load-shared-object "libc.so.6") #t)
      (load-shared-object #f)))

(load-libc)

(define c-abs (foreign-procedure "abs" (int) int))

(display (c-abs -42))
(newline)
(display (c-abs 17))
(newline)
