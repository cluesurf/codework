;;; -*- lexical-binding: t; -*-
(require 'cl-lib)
(require 'cl-generic)

(defvar audit-log nil)

(cl-defstruct (order (:constructor make-order (amount)))
  amount)

(cl-defstruct (audited-order (:include order)
                             (:constructor make-audited-order (amount &optional skip)))
  skip)

(cl-defgeneric compute (item))

(cl-defmethod compute ((item order))
  (order-amount item))

(cl-defmethod compute :around ((item audited-order))
  (if (audited-order-skip item)
      0
    (push "before" audit-log)
    (+ 5 (cl-call-next-method))))

(princ (format "normal=%d log=%S\n"
               (compute (make-audited-order 20))
               (nreverse audit-log)))
(princ (format "skipped=%d\n" (compute (make-audited-order 0 t))))
