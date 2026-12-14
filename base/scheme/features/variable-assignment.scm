(import (scheme base)
        (scheme write))

(define (update-score)
  (let ((score 10))
    (set! score (+ score 15))
    (set! score 40)
    score))

(display (update-score))
(newline)
