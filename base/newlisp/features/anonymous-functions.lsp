(define (make-adder step)
  (letex ((captured step))
    (fn (x) (+ x captured))))

(set 'add-five (make-adder 5))
(println (add-five 7))
