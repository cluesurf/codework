(in-package "ACL2")

(defun factorial (n)
  (declare (xargs :guard (natp n)))
  (if (zp n)
      1
      (* n (factorial (- n 1)))))

(defthm factorial-samples
  (and (equal (factorial 5) 120)
       (equal (factorial 0) 1)))
