(import (scheme base)
        (scheme write))

(define (split-sequence items)
  (apply (lambda (head . tail)
           (list head tail))
         items))

(display (split-sequence '(10 20 30 40)))
(newline)
(display (split-sequence '(7)))
(newline)
