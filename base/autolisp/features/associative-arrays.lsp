(setq scores '(("ada" . 95) ("lin" . 88) ("sam" . 91)))
(setq scores (subst '("lin" . 92) (assoc "lin" scores) scores))
(setq lin-score (cdr (assoc "lin" scores)))

(princ lin-score) ; 92
