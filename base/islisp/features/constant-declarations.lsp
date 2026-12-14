(defconstant max-retries 3)

(defun total-attempts (extra)
  (+ max-retries extra))

(format (standard-output) "~D~%" (total-attempts 2))
