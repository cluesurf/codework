; Runtime values carry type tags rather than fixed variable declarations
(SETQ slot 10)
(SETQ sumResult (IPLUS slot 5))
(SETQ slot "ten")
(SETQ lenResult (NCHARS slot))
(LIST sumResult lenResult) ; => (15 3)
