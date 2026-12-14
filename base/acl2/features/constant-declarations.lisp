(in-package "ACL2")

(defconst *max-retries* 3)

(defun total-attempts (extra)
  (declare (xargs :guard (natp extra)))
  (+ *max-retries* extra))

(defthm total-attempts-sample
  (equal (total-attempts 2) 5))
