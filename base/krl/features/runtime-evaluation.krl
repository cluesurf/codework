; Parse a runtime arithmetic string into a form and evaluate it with EVAL
(SETQ source "6 * 7")
(SETQ parts (TOKENS source))
(SETQ form (LIST (QUOTE ITIMES) (MKATOM (CAR parts)) (MKATOM (CADDR parts))))
(EVAL form) ; => 42
