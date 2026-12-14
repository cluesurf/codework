(define (apply-twice f value)
  (f (f value)))

(println (apply-twice (fn (x) (+ x 3)) 4))
