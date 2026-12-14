(in-package "ACL2")

(defun divmod (dividend divisor)
  (declare (xargs :guard (and (integerp dividend) (posp divisor))))
  (mv (floor dividend divisor)
      (mod dividend divisor)))

(defthm divmod-sample
  (equal (mv-let (q r) (divmod 17 5) (list q r))
         '(3 2)))
