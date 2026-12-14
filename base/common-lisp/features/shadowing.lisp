;; LET* binds sequentially so each new VALUE shadows the prior binding.
(defun parse-and-double (raw)
  (let* ((value raw)
         (value (parse-integer value))
         (value (* value 2)))
    value))

(format t "~A~%" (parse-and-double "42"))
