(defun classify (temp)
  (let ((tier (cond
                ((>= temp 30) "hot")
                ((>= temp 15) "mild")
                (t "cold"))))
    tier))

(format t "~S~%" (classify 32))
(format t "~S~%" (classify 20))
(format t "~S~%" (classify 5))
