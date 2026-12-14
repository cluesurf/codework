; Identical quoted symbols intern to the same object
(define left 'ready)
(define right 'ready)
(define other 'paused)

(run* (q)
  (fresh (same diff)
    (== same (eq? left right))
    (== diff (eq? left other))
    (== q (list same diff))))
; => ((#t #f))
