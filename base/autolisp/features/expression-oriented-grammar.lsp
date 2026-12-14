(defun parity-label (n / label)
  (setq label (if (= (rem n 2) 0) "even" "odd"))
  label
)

(princ (parity-label 4)) ; even
(princ (parity-label 7)) ; odd
