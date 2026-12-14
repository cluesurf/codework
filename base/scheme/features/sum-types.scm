(import (scheme base)
        (scheme write))

(define-record-type <circle>
  (make-circle radius)
  circle?
  (radius circle-radius))

(define-record-type <rectangle>
  (make-rectangle width height)
  rectangle?
  (width rectangle-width)
  (height rectangle-height))

(define (area shape)
  (cond
    ((circle? shape)
     (let ((radius (circle-radius shape)))
       (* 3.141592653589793 radius radius)))
    ((rectangle? shape)
     (* (rectangle-width shape) (rectangle-height shape)))
    (else
     (error "unknown shape" shape))))

(display (area (make-circle 2.0)))
(newline)
(display (area (make-rectangle 3.0 4.0)))
(newline)
