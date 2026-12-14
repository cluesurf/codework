;;; -*- lexical-binding: t; -*-
(require 'eieio)
(require 'cl-generic)

(defclass bank-account ()
  ((owner :initarg :owner :type string)
   (balance :initarg :balance :initform 0 :type number)))

(cl-defgeneric deposit (account amount))

(cl-defmethod deposit ((account bank-account) amount)
  (oset account balance (+ (oref account balance) amount))
  (oref account balance))

(let ((alice (make-instance 'bank-account :owner "Alice" :balance 100))
      (bob (make-instance 'bank-account :owner "Bob" :balance 20)))
  (princ (format "alice=%d bob=%d\n"
                 (deposit alice 50)
                 (oref bob balance))))
