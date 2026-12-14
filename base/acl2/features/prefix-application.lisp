(in-package "ACL2")

(defun compute-scaled (a b c)
  (declare (xargs :guard (and (integerp a) (integerp b) (integerp c))))
  (* (+ a b) c))

(defthm compute-scaled-samples
  (and (equal (compute-scaled 3 4 5) 35)
       (equal (compute-scaled 2 6 3) 24)))
