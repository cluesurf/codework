(defun classify-temp (temp)
  (let ((tier (cond ((>= temp 30) "hot")
                    ((>= temp 15) "mild")
                    (t "cold"))))
    tier))

(format (standard-output) "~A~%" (classify-temp 22))
