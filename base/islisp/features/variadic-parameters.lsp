(defun sum-all (&rest values)
  (let ((total 0))
    (for ((rest values (cdr rest)))
         ((null rest) total)
      (setq total (+ total (car rest))))))

(format (standard-output) "~D~%" (sum-all 1 2 3 4))
