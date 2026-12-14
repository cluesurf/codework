(in-package "ACL2")
(include-book "projects/apply/top" :dir :system)

;; Workaround for ACL2's first-order logic: projects/apply/top provides
;; apply$, defun$, and lambda$ for sound higher-order application.
(defun$ apply-twice (fn value)
  (declare (xargs :guard (and (tamep-functionp fn) (integerp value))))
  (apply$ fn (list (apply$ fn (list value)))))

(defthm apply-twice-samples
  (and (equal (apply-twice (lambda$ (x) (+ x 3)) 4) 10)
       (equal (apply-twice (lambda$ (x) (* x 2)) 3) 12)))
