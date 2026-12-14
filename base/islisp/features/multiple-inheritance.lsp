(defclass <printable> () ())
(defclass <serializable> () ())
(defclass <document> (<printable> <serializable>) ())

(defgeneric print-label (obj))
(defmethod print-label ((obj <printable>)) "label")

(defgeneric to-bytes (obj))
(defmethod to-bytes ((obj <serializable>)) '(1 2))

(let ((doc (create (class <document>))))
  (format (standard-output) "~A ~S~%" (print-label doc) (to-bytes doc)))
