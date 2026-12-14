(in-package "ACL2")

(defconst *left* 'ready)
(defconst *right* 'ready)
(defconst *other* 'paused)

(defun same-symbol-identity (a b)
  (declare (xargs :guard (and (symbolp a) (symbolp b))))
  (eq a b))

(defthm symbol-identity-checks
  (and (equal (same-symbol-identity *left* *right*) t)
       (equal (same-symbol-identity *left* *other*) nil)))
