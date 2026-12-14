(import (scheme base)
        (scheme write)
        (srfi 111))

(define (add-five reference)
  (set-box! reference (+ (unbox reference) 5)))

(define total (box 10))
(add-five total)

(display (unbox total))
(newline)
