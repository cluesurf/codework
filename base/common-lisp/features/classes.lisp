(defclass bank-account ()
  ((owner :initarg :owner :reader account-owner)
   (balance :initarg :balance :initform 0 :accessor account-balance)))

(defgeneric deposit (account amount))

(defmethod deposit ((account bank-account) amount)
  (incf (account-balance account) amount))

(let ((alice (make-instance 'bank-account :owner "Alice" :balance 100))
      (bob   (make-instance 'bank-account :owner "Bob" :balance 20)))
  (format t "alice: ~A~%" (deposit alice 50))
  (format t "bob:   ~A~%" (account-balance bob)))
