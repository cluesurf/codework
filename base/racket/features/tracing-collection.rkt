#lang racket

(struct link (value [next #:mutable]) #:transparent)

(define tail (link "tail" #f))
(define middle (link "middle" tail))
(define head (link "head" middle))

(define-values (weak-a weak-b)
  (let ([orphan-a (link "a" #f)]
        [orphan-b (link "b" #f)])
    (set-link-next! orphan-a orphan-b)
    (set-link-next! orphan-b orphan-a)
    (values (make-weak-box orphan-a)
            (make-weak-box orphan-b))))

(collect-garbage)
(collect-garbage)
(displayln (link-value (link-next (link-next head))))
(displayln (list (weak-box-value weak-a) (weak-box-value weak-b)))
