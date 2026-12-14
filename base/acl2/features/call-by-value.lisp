(in-package "ACL2")

(defun add-ten-locally (amount)
  (declare (xargs :guard (integerp amount)))
  (let ((amount (+ amount 10)))
    amount))

(defun check-call-by-value (price)
  (declare (xargs :guard (integerp price)))
  (mv (add-ten-locally price) price))

(defthm call-by-value-preserves-caller
  (and (equal (mv-let (res orig) (check-call-by-value 50) (list res orig))
              '(60 50))
       (equal (mv-let (res orig) (check-call-by-value 0) (list res orig))
              '(10 0))))
