(in-package "ACL2")

(defun positive-ratio (numerator denominator)
  (declare (xargs :guard (and (rationalp numerator) (rationalp denominator))))
  (assert$ (> denominator 0)
           (/ numerator denominator)))

;; (positive-ratio 10 0) halts execution with an assertion failure.
(defthm positive-ratio-valid
  (equal (positive-ratio 10 2) 5))
