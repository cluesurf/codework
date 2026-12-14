; Quoted string literal with escaped quotes and trailing line feed
(SETQ greeting "Hello, \"world\"\n")
(SETQ charCount (NCHARS greeting))
(SETQ lastChar (NTHCHAR greeting -1))
(LIST greeting charCount (EQ lastChar (CHARACTER 10)))
