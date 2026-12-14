(import (scheme base)
        (scheme write))

(define (block-scope-demo)
  (let ((total 10))
    (let ((inner-total
            (let ((total 25))
              total)))
      (list inner-total total))))

(display (block-scope-demo))
(newline)
