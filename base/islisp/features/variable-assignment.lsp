(defun update-score ()
  (let ((score 10))
    (setq score (+ score 15))
    (setq score 40)
    score))

(format (standard-output) "~D~%" (update-score))
