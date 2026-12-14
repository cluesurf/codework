; Reachable chain survives tracing GC while unreachable cycle is reclaimed
(define tail (cons 'tail '()))
(define middle (cons 'middle tail))
(define head (cons 'head middle))

(let ((orphan-a (cons 'a '()))
      (orphan-b (cons 'b '())))
  (set-cdr! orphan-a orphan-b)
  (set-cdr! orphan-b orphan-a))

(collect) ; tracing GC frees orphan-a <-> orphan-b
(run* (q) (== q head)) ; => ((head middle tail))
