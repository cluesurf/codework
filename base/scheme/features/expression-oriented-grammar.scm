(import (scheme base)
        (scheme write))

(define (parity n)
  (let ((label (if (even? n) "even" "odd")))
    label))

(display (parity 4))
(newline)
(display (parity 7))
(newline)
