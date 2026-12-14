(defstruct (node (:constructor make-node (value)))
  value)

(let* ((first  (make-node 1))
       (second (make-node 1))
       (same   first))
  (format t "eq(first, same):       ~A~%" (eq first same))
  (format t "eq(first, second):     ~A~%" (eq first second))
  (format t "equalp(first, second): ~A~%" (equalp first second)))
