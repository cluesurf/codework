(import (scheme base)
        (scheme write))

(define area
  (let ((width 6)
        (height 7))
    (* width height)))

(display area)
(newline)
