(defun update-score ()
  (let ((score 10))
    (setf score (+ score 15))
    (setf score 40)
    score))

(format t "~A~%" (update-score))
