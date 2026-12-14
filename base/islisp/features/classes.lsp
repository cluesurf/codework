(defclass <bank-account> ()
  ((owner :reader account-owner :initarg owner)
   (balance :accessor account-balance :initarg balance :initform 0)))

(defgeneric deposit (acct amount))
(defmethod deposit ((acct <bank-account>) amount)
  (setf (account-balance acct) (+ (account-balance acct) amount)))

(let ((a (create (class <bank-account>) 'owner "Ada" 'balance 100))
      (b (create (class <bank-account>) 'owner "Bob" 'balance 100)))
  (deposit a 50)
  (format (standard-output) "~D ~D~%" (account-balance a) (account-balance b)))
