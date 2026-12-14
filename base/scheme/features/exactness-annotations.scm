(import (scheme base)
        (scheme write))

(define exact-half #e0.5)
(define inexact-three #i3)
(define exact-sum (+ #e0.1 #e0.2))

(display (list (exact? exact-half) exact-half))
(newline)
(display (list (exact? inexact-three) inexact-three))
(newline)
(display exact-sum)
(newline)
