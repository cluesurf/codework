(defun handle-step (state)
  (+ state 1))

(defun make-worker (initial-count)
  (let ((count initial-count))
    (lambda ()
      (setf count (funcall 'handle-step count)))))

(let ((worker (make-worker 4)))
  (format t "v1 call: ~A~%" (funcall worker))
  ;; Replace handle-step live while preserving the worker's existing state (5).
  (setf (fdefinition 'handle-step)
        (lambda (state) (+ state 10)))
  (format t "v2 call: ~A~%" (funcall worker)))
