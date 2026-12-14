(defun halvings (n)
  (let ((count 0))
    (while (> n 1)
      (setq n (div n 2))
      (setq count (+ count 1)))
    count))

(format (standard-output) "~D ~D~%" (halvings 1) (halvings 16))
