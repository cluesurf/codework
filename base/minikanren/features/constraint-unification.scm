; CLP(FD) / cKanren finite-domain constraint unification
(define (valid-porto p)
  (infd p (range 1024 65535)))

(define compatible
  (run* (port)
    (valid-porto port)
    (== port 8080)))

(define conflicting
  (run* (port)
    (valid-porto port)
    (== port 8080)
    (== port 9090)))
; compatible => (8080), conflicting => ()
