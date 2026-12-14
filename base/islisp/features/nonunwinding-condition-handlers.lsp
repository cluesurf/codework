(defclass <low-disk-condition> (<serious-condition>)
  ((free-mb :reader low-disk-free-mb :initarg free-mb)))

(defun check-disk (free-mb)
  (let ((cond-obj (create (class <low-disk-condition>) 'free-mb free-mb)))
    (signal-condition cond-obj t)
    (+ free-mb 100)))

(let ((result (with-handler
                (lambda (c)
                  (format (standard-output) "warn: ~D~%" (low-disk-free-mb c))
                  (continue-condition c nil))
                (check-disk 12))))
  (format (standard-output) "continued: ~D~%" result))
