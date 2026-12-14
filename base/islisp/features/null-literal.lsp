(defun display-name (nickname)
  (if (null nickname)
      "guest"
      nickname))

(let ((nickname nil))
  (format (standard-output) "~A~%" (display-name nickname))
  (format (standard-output) "~A~%" (display-name "Ada")))
