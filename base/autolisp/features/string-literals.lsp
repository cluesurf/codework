(setq greeting "Hello, \"world\"\n")
(setq char-count (strlen greeting))
(setq ends-with-lf (= (substr greeting char-count 1) "\n"))

(princ greeting)
(princ ends-with-lf) ; T
