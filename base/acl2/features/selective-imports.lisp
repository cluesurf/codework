(in-package "ACL2")

(defpkg "STATS" *acl2-exports*)

(defun stats::stat-min (a b) (if (<= a b) a b))
(defun stats::stat-max (a b) (if (>= a b) a b))
(defun stats::stat-abs (x) (if (< x 0) (- x) x))

;; Import only stat-min and stat-max into APP; stat-abs stays unimported.
(defpkg "APP"
  (union-eq '(stats::stat-min stats::stat-max) *acl2-exports*))

(defun app::bounds (a b)
  (list (app::stat-min a b)
        (app::stat-max a b)))

(defthm selective-import-check
  (equal (app::bounds 3 7) '(3 7)))
