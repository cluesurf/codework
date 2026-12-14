(defun parity-label (n)
  (let ((label (if (= (mod n 2) 0) "even" "odd")))
    label))

(format (standard-output) "~A ~A~%" (parity-label 4) (parity-label 7))
