(defun record-sign (n log)
  (cond
    ((> n 0) (vector-push-extend "pos" log))
    ((= n 0) (vector-push-extend "zero" log))
    (t (vector-push-extend "neg" log)))
  log)

(let ((log (make-array 0 :adjustable t :fill-pointer 0)))
  (record-sign 5 log)
  (record-sign 0 log)
  (record-sign -3 log))
