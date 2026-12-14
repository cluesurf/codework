(import (scheme base)
        (scheme write)
        (srfi 151))

(define left-shifted (arithmetic-shift 3 2))
(define arithmetic-right (arithmetic-shift -16 -2))
(define logical-right-32
  (arithmetic-shift (bitwise-and -16 #xFFFFFFFF) -2))

(display (list left-shifted arithmetic-right logical-right-32))
(newline)
