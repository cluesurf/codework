(import (scheme base)
        (scheme write))

(define allowed-roles '("admin" "editor" "viewer"))

(define (allowed-role? role)
  (if (member role allowed-roles) #t #f))

(display (allowed-role? "editor"))
(newline)
(display (allowed-role? "guest"))
(newline)
