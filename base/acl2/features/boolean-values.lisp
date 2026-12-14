(in-package "ACL2")

(defconst *is-ready* t)
(defconst *has-error* nil)

(defthm boolean-operations
  (and (equal (and *is-ready* (not *has-error*)) t)
       (equal (or (not *is-ready*) *has-error*) nil)
       (equal (or nil (> 3 5)) nil)
       (booleanp t)
       (booleanp nil)
       (not (booleanp 1))))
