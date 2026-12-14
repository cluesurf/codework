; Execute directly from source with zero build artifacts written to disk:
;   chibi-scheme source-interpretation.scm
(import (scheme base)
        (scheme write))

(define (hello)
  (display "Hello, Ada!")
  (newline))

(hello)
