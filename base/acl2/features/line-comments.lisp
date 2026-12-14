(in-package "ACL2")

; Compute twice the given integer input.
(defun double-value (n)
  (declare (xargs :guard (integerp n)))
  (* 2 n)) ; Multiply n by 2 and return the result.

(defthm double-value-samples
  (and (equal (double-value 6) 12)
       (equal (double-value -3) -6)))
