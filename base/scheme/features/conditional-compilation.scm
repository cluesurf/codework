(import (scheme base)
        (scheme write))

(cond-expand
  (windows
    (define (platform-separator) "\\"))
  (else
    (define (platform-separator) "/")))

(display (platform-separator))
(newline)
