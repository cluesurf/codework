(let ((scores (make-hash-table :test #'equal)))
  (setf (gethash "ada" scores) 95
        (gethash "lin" scores) 88
        (gethash "sam" scores) 91)
  (setf (gethash "lin" scores) 92)
  (format t "lin: ~A~%" (gethash "lin" scores))
  (format t "ada: ~A~%" (gethash "ada" scores)))
