(import (scheme base)
        (scheme write))

(define (dynamic-sequence)
  (let ((slot 10))
    (let ((first (+ slot 5)))
      (set! slot "ten")
      (let ((second (string-length slot)))
        (list first second)))))

(display (dynamic-sequence))
(newline)
