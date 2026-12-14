(set 'scale 2)

(define (scaled value)
  (* value scale))

(define (with-scale-ten value)
  (let (scale 10)
    (scaled value)))

(println (with-scale-ten 4))
(println (scaled 4))
