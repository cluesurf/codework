(import (scheme base)
        (scheme write)
        (srfi 204))

(define (classify-score score)
  (match score
    (100 "perfect")
    ((? (lambda (n) (<= 80 n 99))) "strong")
    ((? (lambda (n) (<= 60 n 79))) "passing")
    (_ "retry")))

(for-each
 (lambda (score)
   (display (classify-score score))
   (newline))
 '(100 88 65 42))
