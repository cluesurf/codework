; Explicit boolean symbols T and NIL with logical connectives
(SETQ isReady T)
(SETQ hasError NIL)
(SETQ canRun (AND isReady (NOT hasError)))
(SETQ failed (OR (NOT isReady) hasError))
(SETQ isStrictBool (OR (EQ 1 T) (EQ 1 NIL)))
(LIST canRun failed isStrictBool) ; => (T NIL NIL)
