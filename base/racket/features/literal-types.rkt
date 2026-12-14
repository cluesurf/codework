#lang typed/racket

(define-type Direction (U 'north 'south 'east 'west))

(: step (-> Direction (List Integer Integer)))
(define (step direction)
  (case direction
    [(north) '(0 1)]
    [(south) '(0 -1)]
    [(east)  '(1 0)]
    [(west)  '(-1 0)]))

(displayln (step 'north))
