(setq left 'ready)
(setq right 'ready)
(setq other 'paused)

(setq same-symbol (eq left right))       ; T
(setq diff-symbol (eq left other))       ; nil
(princ (list same-symbol diff-symbol))
