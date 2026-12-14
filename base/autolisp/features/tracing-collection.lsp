; Build a reachable chain and temporary unreachable nodes, then invoke GC
(setq head (list "head" (list "middle" (list "tail" nil))))
(defun build-orphans (/ orphan-a orphan-b)
  (setq orphan-a (list "orphanA" "orphanB")
        orphan-b (list "orphanB" orphan-a))
  nil
)

(build-orphans)
(gc)
(princ (car head)) ; head survives tracing collection
