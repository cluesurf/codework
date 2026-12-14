(in-package "ACL2")

(defun make-node (label children)
  (list 'node label children))

(defun compare-nodes ()
  (let ((left (make-node "a" (list 1 2)))
        (right (make-node "a" (list 1 2)))
        (other (make-node "a" (list 1 3))))
    (list (equal left right)
          (equal left other))))

(defthm structural-equality-check
  (equal (compare-nodes) '(t nil)))
