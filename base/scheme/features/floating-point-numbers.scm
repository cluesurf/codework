(import (scheme base)
        (scheme inexact)
        (scheme write))

(define (circle-area radius)
  (* 3.141592653589793 radius radius))

(define positive-infinity (/ 1.0 0.0))
(define not-a-number (/ 0.0 0.0))

(display (circle-area 2.5))
(newline)
(display (list positive-infinity (infinite? positive-infinity)))
(newline)
(display (list (nan? not-a-number) (= not-a-number not-a-number)))
(newline)
