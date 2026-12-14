(define-condition non-positive-error (error)
  ((value :initarg :value :reader error-value)))

(defun parse-positive (text)
  (let ((n (parse-integer text)))
    (when (<= n 0)
      (error 'non-positive-error :value n))
    n))

(defun safe-positive (text)
  (handler-case (parse-positive text)
    (non-positive-error () 0)
    (parse-error () 0)))

(format t "~A~%" (safe-positive "12"))
(format t "~A~%" (safe-positive "-4"))
