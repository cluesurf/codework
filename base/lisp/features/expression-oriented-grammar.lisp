(defun parity-label (n)
  (let ((label (if (evenp n) "even" "odd")))
    label))

(list (parity-label 4) (parity-label 7))
