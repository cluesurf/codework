(in-package "ACL2")

(defun unsigned-right-shift-32 (value bits)
  (declare (xargs :guard (and (integerp value) (natp bits))))
  (ash (logand value #xFFFFFFFF) (- bits)))

(defthm shift-operator-samples
  (and (equal (ash 3 2) 12)
       (equal (ash -16 -2) -4)
       (equal (unsigned-right-shift-32 -16 2) 1073741820)))
