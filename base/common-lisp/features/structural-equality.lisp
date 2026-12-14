(defstruct (node (:constructor make-node (label children)))
  label
  children)

(let ((first  (make-node "a" (list 1 2)))
      (second (make-node "a" (list 1 2)))
      (third  (make-node "a" (list 1 3))))
  (format t "same structure: ~A~%" (equalp first second))
  (format t "same identity:  ~A~%" (eq first second))
  (format t "diff structure: ~A~%" (equalp first third)))
