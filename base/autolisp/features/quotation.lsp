(setq form '(+ 1 2))
(setq elem-count (length form))  ; 3
(setq head-sym (car form))       ; +

(princ (list form elem-count head-sym))
