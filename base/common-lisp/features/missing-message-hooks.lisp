(defclass dynamic-proxy () ())

(defgeneric fetch-user (target id))
(defgeneric ping (target))

(defun format-missing-call (name args)
  (format nil "called:~(~A~)(~{~A~^, ~})" name args))

(defmethod no-applicable-method ((gf (eql #'fetch-user)) &rest args)
  (format-missing-call 'fetch-user (rest args)))

(defmethod no-applicable-method ((gf (eql #'ping)) &rest args)
  (format-missing-call 'ping (rest args)))

(let ((proxy (make-instance 'dynamic-proxy)))
  (format t "~S~%" (fetch-user proxy 42))
  (format t "~S~%" (ping proxy)))
