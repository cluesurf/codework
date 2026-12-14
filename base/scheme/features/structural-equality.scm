(import (scheme base)
        (scheme write))

(define (make-node label children)
  (vector 'node label children))

(define left (make-node "a" (list 1 2)))
(define right (make-node "a" (list 1 2)))
(define other (make-node "a" (list 1 3)))

(display (equal? left right))
(newline)
(display (equal? left other))
(newline)
