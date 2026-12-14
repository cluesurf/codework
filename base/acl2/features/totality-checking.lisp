(in-package "ACL2")

;; Logic-mode definitions require proving well-founded termination and
;; total coverage over all ACL2 objects.
(defun list-length (xs)
  (declare (xargs :mode :logic
                  :guard (true-listp xs)
                  :measure (acl2-count xs)))
  (if (consp xs)
      (+ 1 (list-length (cdr xs)))
      0))

(defthm list-length-sample
  (equal (list-length '(1 2 3)) 3))
