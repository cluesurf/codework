; Interned symbols compare by pointer identity in constant time
(SETQ left (QUOTE ready))
(SETQ right (QUOTE ready))
(SETQ paused (QUOTE paused))
(LIST (EQ left right) (EQ left paused)) ; => (T NIL)
