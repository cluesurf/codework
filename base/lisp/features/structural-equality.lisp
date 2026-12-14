(defstruct (node (:constructor make-node (label items)))
  label items)

(let ((left (make-node "a" (list 1 2)))
      (right (make-node "a" (list 1 2))))
  (list (eq left right)
        (equalp left right)))
