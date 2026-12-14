(in-package "ACL2")

;; Cons lists and fast alists in ACL2 are purely persistent: deriving
;; a new version shares existing structure without mutating `base`.
(defun derive-version (base item)
  (declare (xargs :guard (true-listp base)))
  (let ((next (append base (list item))))
    (mv base next)))

(defthm base-remains-unchanged
  (equal (mv-let (orig next) (derive-version '(1 2 3) 4)
                 (list orig next))
         '((1 2 3) (1 2 3 4))))
