(defun parse-positive (text)
  (let ((value (parse-integer text)))
    (when (<= value 0)
      (error "Non-positive integer: ~a" value))
    value))

(defun safe-parse-positive (text)
  (handler-case (parse-positive text)
    (error () 0)))

(list (safe-parse-positive "-4") (safe-parse-positive "12"))
