(import (scheme base)
        (scheme write)
        (srfi 226 control shift-reset))

(define result
  (reset
    (+ 10
       (shift k (+ (k 3) (k 5))))))

(display result)
(newline)
