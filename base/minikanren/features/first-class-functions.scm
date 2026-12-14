(define (add-one x) (+ x 1))
(define (square x) (* x x))

(define ops (list add-one square))

(define (apply-pipeline value fns)
  (if (null? fns)
      value
      (apply-pipeline ((car fns) value) (cdr fns))))

(run* (q) (== q (apply-pipeline 3 ops)))
; => (16)
