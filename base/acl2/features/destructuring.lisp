(in-package "ACL2")

(defun unpack-point (point)
  (case-match point
    (('point x y) (list x y))
    (& nil)))

(defun unpack-pair (pair)
  (case-match pair
    ((name score) (list name score))
    (& nil)))

(defthm destructuring-samples
  (and (equal (unpack-point '(point 3 4)) '(3 4))
       (equal (unpack-pair '("Ada" 42)) '("Ada" 42))))
