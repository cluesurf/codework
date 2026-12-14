(defun parse-or-default (text fallback)
  (handler-case (parse-integer text)
    (parse-error () fallback)))

(format t "~A~%" (parse-or-default "42" 0))
(format t "~A~%" (parse-or-default "bad" 0))
