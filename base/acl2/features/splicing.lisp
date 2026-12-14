(in-package "ACL2")

(defun wrap-middle (middle)
  `(1 ,@middle 5))

(defthm splicing-flattens-inline
  (and (equal (wrap-middle '(2 3 4)) '(1 2 3 4 5))
       (equal (wrap-middle nil) '(1 5))))
