(defparameter *audit-log* nil)

(defclass order ()
  ((amount :initarg :amount :reader order-amount)))

(defclass audited-order (order)
  ((skip :initarg :skip :initform nil :reader order-skip-p)))

(defgeneric compute (item))

(defmethod compute ((item order))
  (order-amount item))

(defmethod compute :around ((item audited-order))
  (if (order-skip-p item)
      0
      (progn
        (push "before" *audit-log*)
        (+ 5 (call-next-method)))))

(format t "normal: ~A log=~A~%"
        (compute (make-instance 'audited-order :amount 20))
        (reverse *audit-log*))
(format t "skipped: ~A~%"
        (compute (make-instance 'audited-order :amount 20 :skip t)))
