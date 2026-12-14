(define (appendo l s out)
  (conde
    ((== '() l) (== s out))
    ((fresh (a d res)
       (== (cons a d) l)
       (== (cons a res) out)
       (appendo d s res)))))

; Solve bidirectionally for unbound logic variable target
(run* (target)
  (appendo '(1 2) target '(1 2 3 4)))
; => ((3 4))
