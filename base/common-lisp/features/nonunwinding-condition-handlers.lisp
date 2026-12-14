(define-condition low-disk-condition (condition)
  ((free-megabytes :initarg :free-megabytes :reader free-megabytes)))

(defun check-disk (free-mb)
  (when (< free-mb 50)
    (signal 'low-disk-condition :free-megabytes free-mb))
  (format nil "continued with ~A MB free" free-mb))

(handler-bind
    ((low-disk-condition
       (lambda (c)
         (format t "warn: ~A~%" (free-megabytes c)))))
  (format t "~A~%" (check-disk 12)))
