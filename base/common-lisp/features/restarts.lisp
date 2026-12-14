(define-condition bad-cell (error)
  ((text :initarg :text :reader bad-cell-text)))

(defun parse-cell (raw)
  (handler-case (parse-integer raw)
    (parse-error () (error 'bad-cell :text raw))))

(defun parse-row (values)
  (loop for raw in values
        for parsed = (restart-case (parse-cell raw)
                       (use-zero () 0)
                       (skip-entry () :skip))
        unless (eq parsed :skip)
          collect parsed))

(flet ((run-with (restart-name)
         (handler-bind ((bad-cell (lambda (c)
                                    (declare (ignore c))
                                    (invoke-restart restart-name))))
           (parse-row '("4" "bad" "6")))))
  (format t "use-zero:   ~A~%" (run-with 'use-zero))
  (format t "skip-entry: ~A~%" (run-with 'skip-entry)))
