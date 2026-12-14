#lang racket

(define rectangle%
  (class object%
    (init-field width height)
    (unless (and (> width 0) (> height 0))
      (error 'rectangle% "width and height must be positive"))
    (field [area (* width height)])
    (super-new)))

(define rect (new rectangle% [width 3] [height 6]))
(displayln (list (get-field width rect)
                 (get-field height rect)
                 (get-field area rect)))
(with-handlers ([exn:fail? (lambda (e) (displayln (exn-message e)))])
  (new rectangle% [width -1] [height 4]))
