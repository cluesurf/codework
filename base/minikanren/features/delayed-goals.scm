; CLP(FD) inequality suspends on unbound x until instantiation
(define suspended
  (run* (x)
    (>fd x 10)))

(define passes
  (run* (x)
    (>fd x 10)
    (== x 15)))

(define fails
  (run* (x)
    (>fd x 10)
    (== x 5)))
; passes => (15), fails => ()
