(import (scheme base)
        (scheme write))

; R7RS vertical-bar escapes allow reserved words or special characters in names.
(define (read-escaped)
  (let ((|type| "widget"))
    |type|))

(display (read-escaped))
(newline)
