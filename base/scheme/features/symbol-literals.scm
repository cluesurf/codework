(import (scheme base)
        (scheme write))

(define left 'ready)
(define right 'ready)
(define other 'paused)

(display (eq? left right))
(newline)
(display (eq? left other))
(newline)
