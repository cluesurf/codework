;; ~6A left-aligns inside a 6-character column and ~,2F rounds to 2 decimals.
(defun format-row (label value)
  (format nil "~6A=~,2F" label value))

(let ((row (format-row "pi" 3.14159)))
  (format t "~S~%" row)
  (format t "~S~%" (format-row "e" 2.71828)))
