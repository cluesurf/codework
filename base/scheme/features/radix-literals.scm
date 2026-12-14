(import (scheme base)
        (scheme write))

(define binary-value #b101010)
(define octal-value #o52)
(define hexadecimal-value #x2A)

(display (list binary-value octal-value hexadecimal-value))
(newline)
(display (= binary-value octal-value hexadecimal-value 42))
(newline)
