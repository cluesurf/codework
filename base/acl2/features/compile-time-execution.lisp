(in-package "ACL2")

(defun factorial (n)
  (declare (xargs :guard (natp n)))
  (if (zp n)
      1
      (* n (factorial (- n 1)))))

;; Computed at book-certification / compile time and embedded as a constant.
(make-event
 `(defconst *fact-6* ',(factorial 6)))

(defthm fact-6-constant
  (equal *fact-6* 720))
