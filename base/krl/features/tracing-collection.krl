; Reachable chain survives tracing GC while unreachable cycle is reclaimed
(SETQ tail (CONS 'tail NIL))
(SETQ middle (CONS 'middle tail))
(SETQ head (CONS 'head middle))

(PROG (orphanA orphanB)
  (SETQ orphanA (CONS 'a NIL))
  (SETQ orphanB (CONS 'b orphanA))
  (RPLACD orphanA orphanB))

(RECLAIM)
(LIST (CAR head) (CAR (CDR head)) (CAR (CDR (CDR head)))) ; => (head middle tail)
