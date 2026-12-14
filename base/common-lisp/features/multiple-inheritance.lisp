(defclass printable () ())
(defclass serializable () ())
(defclass document (printable serializable) ())

(defgeneric print-label (item))
(defgeneric to-bytes (item))

(defmethod print-label ((item printable)) "label")
(defmethod to-bytes ((item serializable)) '(1 2))

(let ((doc (make-instance 'document)))
  (format t "~S~%" (print-label doc))
  (format t "~A~%" (to-bytes doc)))
