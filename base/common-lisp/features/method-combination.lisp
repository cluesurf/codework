(defclass base-record () ())
(defclass checked-record (base-record) ())

(defgeneric validate (item trace))

(defmethod validate :before ((item base-record) trace)
  (vector-push-extend "before:base" trace))
(defmethod validate :before ((item checked-record) trace)
  (vector-push-extend "before:checked" trace))
(defmethod validate ((item checked-record) trace)
  (vector-push-extend "primary:checked" trace))
(defmethod validate :after ((item base-record) trace)
  (vector-push-extend "after:base" trace))
(defmethod validate :after ((item checked-record) trace)
  (vector-push-extend "after:checked" trace))

(let ((trace (make-array 0 :adjustable t :fill-pointer 0)))
  (validate (make-instance 'checked-record) trace)
  (format t "~A~%" trace))
