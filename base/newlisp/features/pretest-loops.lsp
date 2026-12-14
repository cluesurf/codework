(define (halvings n)
  (let (steps 0)
    (while (> n 1)
      (set 'n (/ n 2))
      (inc steps))
    steps))

(println (halvings 1))
(println (halvings 16))
