(import (scheme base)
        (scheme write))

(define (circle-area radius)
  (let ((π 3.14159)
        (δ (* radius radius)))
    (* π δ)))

(display (circle-area 2))
(newline)
(display (circle-area 1))
(newline)
