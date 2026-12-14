(define (pow-big base exp)
  (let (acc 1L)
    (dotimes (_ exp)
      (set 'acc (* acc base)))
    acc))

(define (factorial n)
  (let (acc 1L)
    (for (i 2 n)
      (set 'acc (* acc i)))
    acc))

(println (pow-big 2L 100))
(println (factorial 30))
