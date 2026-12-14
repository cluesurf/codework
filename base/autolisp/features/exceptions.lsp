(defun parse-positive (text / value)
  (setq value (atoi text))
  (if (<= value 0)
    (eval (list 'non-positive-error text))
    value
  )
)

(defun parse-or-zero (text / res)
  (setq res (vl-catch-all-apply 'parse-positive (list text)))
  (if (vl-catch-all-error-p res) 0 res)
)

(princ (list (parse-or-zero "-4") (parse-or-zero "12"))) ; (0 12)
