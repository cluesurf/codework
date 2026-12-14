(in-package "ACL2")

(defun compute-net-total (gross-amount discount-amount)
  (declare (xargs :guard (and (integerp gross-amount)
                              (integerp discount-amount))))
  (- gross-amount discount-amount))

(defthm compute-net-total-samples
  (and (equal (compute-net-total 100 15) 85)
       (equal (compute-net-total 40 0) 40)))
