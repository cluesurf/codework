(defun temp-tier (temp / tier)
  (setq tier
    (cond
      ((>= temp 30) "hot")
      ((>= temp 15) "mild")
      (T "cold")
    )
  )
  tier
)

(princ (temp-tier 22)) ; mild
