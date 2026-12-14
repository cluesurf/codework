(import (scheme base)
        (scheme write))

(define letter #\A)
(define omega #\x03A9)

(display (char->integer letter))
(newline)
(display (char->integer omega))
(newline)
