(defun display-name (nickname)
  (if (null nickname)
    "guest"
    nickname
  )
)

(setq nickname nil)
(princ (display-name nickname)) ; guest
(princ (display-name ""))       ; empty string is not nil
