(defclass <order> ()
  ((amount :reader order-amount :initarg amount)))
(defclass <audited-order> (<order>) ())

(defgeneric compute (order))
(defmethod compute ((order <order>))
  (order-amount order))
(defmethod compute :around ((order <audited-order>))
  (format (standard-output) "before~%")
  (+ (call-next-method) 5))

(let ((ord (create (class <audited-order>) 'amount 20)))
  (format (standard-output) "~D~%" (compute ord)))
