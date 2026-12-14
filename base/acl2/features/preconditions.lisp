(in-package "ACL2")

;; Guard obligations act as static preconditions: callers must prove
;; (/= b 0) to pass guard verification.
(defun safe-div (a b)
  (declare (xargs :guard (and (rationalp a) (rationalp b) (/= b 0))))
  (/ a b))

(defun guarded-call (a b)
  (declare (xargs :guard (and (rationalp a) (rationalp b))))
  (if (/= b 0)
      (safe-div a b)
      0))

(defthm safe-div-sample
  (equal (guarded-call 10 2) 5))
