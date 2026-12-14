(defun fetch-with-retry (fail-once)
  (let ((attempts 0))
    (handler-bind
        ((error (lambda (err)
                  (declare (ignore err))
                  (incf attempts)
                  (invoke-restart 'retry))))
      (loop
        (restart-case
            (progn
              (when (and fail-once (zerop attempts))
                (error "transient failure"))
              (return (list :ok attempts)))
          (retry () nil))))))

(format t "~A~%" (fetch-with-retry t))
(format t "~A~%" (fetch-with-retry nil))
