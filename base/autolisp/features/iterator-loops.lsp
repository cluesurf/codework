(defun total-word-length (words / total)
  (setq total 0)
  (foreach word words
    (setq total (+ total (strlen word)))
  )
  total
)

(princ (total-word-length '("ant" "bear" "cat"))) ; 10
