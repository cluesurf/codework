(import (scheme base)
        (scheme write))

(define is-ready #t)
(define has-error #f)

(display (and is-ready (not has-error)))
(newline)
(display (or (not is-ready) has-error))
(newline)
(display (or #f (> 3 5)))
(newline)
(display (list (boolean? #t) (boolean? 1)))
(newline)
