(defun split-head-tail (items)
  (destructuring-bind (head &rest tail) items
    (values head tail)))

(multiple-value-bind (head tail) (split-head-tail '(10 20 30 40))
  (format t "head=~A tail=~A~%" head tail))
(multiple-value-bind (head tail) (split-head-tail '(7))
  (format t "head=~A tail=~A~%" head tail))
