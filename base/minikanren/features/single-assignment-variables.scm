; Consistent re-unification with 42 succeeds
(define consistent
  (run* (answer)
    (== answer 42)
    (== answer 42)))

; Conflicting assignment of 99 to the same logic variable fails
(define conflicting
  (run* (answer)
    (== answer 42)
    (== answer 99)))
; consistent => (42), conflicting => ()
