(let ((scores (make-hash-table :test #'equal)))
  (setf (gethash "ada" scores) 95
        (gethash "lin" scores) 88
        (gethash "sam" scores) 91)
  (setf (gethash "lin" scores) 92)
  (gethash "lin" scores))
