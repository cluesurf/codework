(in-package "ACL2")

(defun factorial (n)
  (declare (xargs :guard (natp n)))
  (if (zp n)
      1
      (* n (factorial (- n 1)))))

(defthm exact-bigint-values
  (and (equal (expt 2 100) 1267650600228229401496703205376)
       (equal (factorial 30) 265252859812191058636308480000000)))
