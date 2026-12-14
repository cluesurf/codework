(defun run-with-cleanup (should-fail log)
  (vector-push-extend "open" log)
  (unwind-protect
       (when should-fail
         (error "boom"))
    (vector-push-extend "closed" log)))

(let ((ok-log (make-array 0 :adjustable t :fill-pointer 0))
      (err-log (make-array 0 :adjustable t :fill-pointer 0)))
  (run-with-cleanup nil ok-log)
  (ignore-errors (run-with-cleanup t err-log))
  (format t "normal: ~A~%" ok-log)
  (format t "error:  ~A~%" err-log))
