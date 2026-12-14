(defclass named () ((name :initarg :name :reader person-name)))
(defclass aged () ((age :initarg :age :reader person-age)))
(defclass person (named aged) ())

(deftype named-and-aged () '(and named aged))

(defun badge (entry)
  (check-type entry named-and-aged)
  (format nil "~A (~A)" (person-name entry) (person-age entry)))

(format t "~S~%" (badge (make-instance 'person :name "Ada" :age 36)))
(handler-case (badge (make-instance 'named :name "Ada"))
  (type-error (err) (format t "rejected: ~A~%" (type-of err))))
