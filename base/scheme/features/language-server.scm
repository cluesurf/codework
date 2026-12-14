; scheme-langserver provides hover signatures and go-to-definition
; for greet across R6RS and R7RS Scheme workspaces.
(import (scheme base)
        (scheme write))

(define (greet name)
  (string-append "Hello, " name "!"))

(display (greet "Ada"))
(newline)
