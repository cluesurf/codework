;; Uses trivial-garbage for portable object finalizers.
(asdf:load-system :trivial-garbage)

(defstruct resource-handle id)
(defparameter *cleanup-log* nil)

(defun create-tracked-handle (id)
  (let ((handle (make-resource-handle :id id)))
    (trivial-garbage:finalize handle
                              (lambda ()
                                (push "released" *cleanup-log*)))
    handle))

(let ((handle (create-tracked-handle 1)))
  (setf handle nil))
(trivial-garbage:gc :full t)
(format t "log: ~A~%" *cleanup-log*)
