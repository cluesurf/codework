(in-package "ACL2")

(defun parity (n)
  (declare (xargs :guard (integerp n)))
  (let ((label (if (= (mod n 2) 0) "even" "odd")))
    label))

(defthm parity-samples
  (and (equal (parity 4) "even")
       (equal (parity 7) "odd")))
