; Transpile Scheme to portable C source with Chicken or Gambit:
;   csc -t source-to-source-transpilation.scm -o greet.c
(import (scheme base)
        (scheme write))

(define (greet name)
  (string-append "Hello, " name "!"))

(display (greet "Ada"))
(newline)
