(import (scheme base)
        (scheme write))

(define (active-value)
  #| Outer block comment disabling legacy code:
     (+ 10 #| inner nested comment (+ 20 30) |# 40)
  |#
  42)

(display (active-value))
(newline)
