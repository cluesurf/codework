; Pure relational and functional definitions have zero side effects
(define (square-sum a b)
  (+ (* a a) (* b b)))

(define (square-sumo a b out)
  (project (a b)
    (== out (+ (* a a) (* b b)))))

(run* (q) (square-sumo 3 4 q))
; => (25)
