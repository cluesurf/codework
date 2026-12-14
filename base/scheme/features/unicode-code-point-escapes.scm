(import (scheme base)
        (scheme write))

(define badge "\x03BB; \x1F680;")

(display badge)
(newline)
(display (map char->integer (string->list badge)))
(newline)
