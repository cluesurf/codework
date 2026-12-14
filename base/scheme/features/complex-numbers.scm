(import (scheme base)
        (scheme complex)
        (scheme write))

(define first 3+4i)
(define second 1-2i)

(display (+ first second))
(newline)
(display (* first second))
(newline)
(display (magnitude first))
(newline)
