(define (add-one x) (+ x 1))
(define (square x) (* x x))

(set 'ops (list add-one square))
(set 'value 3)
(dolist (op ops)
  (set 'value (op value)))

(println value)
