;; Conditional forms evaluate directly to values without temporary variables.
(defun parity (n)
  (let ((label (if (evenp n) "even" "odd")))
    label))

(format t "~S~%" (parity 4))
(format t "~S~%" (parity 7))
