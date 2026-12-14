(in-package "ACL2")

(defun safe-divides (divisor dividend)
  (declare (xargs :guard (and (integerp divisor) (integerp dividend))))
  (and (/= divisor 0)
       (= (mod dividend divisor) 0)))

;; In ACL2, OR expands to IF, so the right branch never evaluates when
;; the left operand is already true (t).
(defun probe-short-circuit ()
  (or t (er hard 'probe-short-circuit "right operand must not run")))

(defthm short-circuit-samples
  (and (equal (safe-divides 0 10) nil)
       (equal (safe-divides 5 10) t)
       (equal (probe-short-circuit) t)))
