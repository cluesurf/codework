(defun update-score (/ score)
  (setq score 10)
  (setq score (+ score 15))
  (setq score 40)
  score
)

(princ (update-score)) ; 40
