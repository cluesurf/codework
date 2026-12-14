(defstruct (ref (:constructor make-ref (value)))
  value)

(defun add-five (cell)
  (incf (ref-value cell) 5))

(let ((total (make-ref 10)))
  (add-five total)
  (format t "~A~%" (ref-value total)))
