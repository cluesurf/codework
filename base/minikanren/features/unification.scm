; Structural unification binds x, y, and z simultaneously
(run* (q)
  (fresh (x y z)
    (== `(pair ,x (node 3 ,y))
        `(pair 10 (node ,z 20)))
    (== (list x y z) q)))
; => ((10 20 3))
