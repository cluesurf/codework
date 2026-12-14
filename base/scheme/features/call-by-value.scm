(import (scheme base)
        (scheme write))

(define (add-ten-locally amount)
  (set! amount (+ amount 10))
  amount)

(for-each
 (lambda (initial)
   (let* ((price initial)
          (updated (add-ten-locally price)))
     (display (list updated price))
     (newline)))
 '(50 0))
