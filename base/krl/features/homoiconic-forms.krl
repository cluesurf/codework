; Code is represented as ordinary lists and transformed before evaluation
(SETQ expr (QUOTE (IPLUS 2 3)))
(SETQ op (CAR expr))
(SETQ transformed (CONS (QUOTE ITIMES) (CDR expr)))
(LIST op transformed (EVAL transformed)) ; => (IPLUS (ITIMES 2 3) 6)
