(in-package "ACL2")

;; ACL2 provides exact complex rationals (#c(real imag)); there are no
;; inexact IEEE floats in ACL2's logic.
(defconst *first* #c(3 4))
(defconst *second* #c(1 -2))

(defun int-sqrt-aux (n guess)
  (declare (xargs :guard (and (natp n) (natp guess))
                  :measure (nfix (- n guess))))
  (if (or (>= guess n) (> (* (+ guess 1) (+ guess 1)) n))
      guess
      (int-sqrt-aux n (+ guess 1))))

(defun exact-magnitude (z)
  (declare (xargs :guard (and (complex-rationalp z)
                              (integerp (realpart z))
                              (integerp (imagpart z)))))
  (let ((norm-sq (+ (* (realpart z) (realpart z))
                    (* (imagpart z) (imagpart z)))))
    (int-sqrt-aux norm-sq 0)))

(defthm complex-arithmetic-samples
  (and (equal (+ *first* *second*) #c(4 2))
       (equal (* *first* *second*) #c(11 -2))
       (equal (exact-magnitude *first*) 5)))
