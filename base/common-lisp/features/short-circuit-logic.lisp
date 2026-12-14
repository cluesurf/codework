(defparameter *probe-count* 0)

(defun probe-side-effect ()
  (incf *probe-count*)
  t)

(defun safe-divides (divisor dividend)
  (and (/= divisor 0)
       (zerop (mod dividend divisor))))

(format t "safe-divides: ~A~%" (safe-divides 0 10))
(format t "short-circuit: ~A~%" (or t (probe-side-effect)))
(format t "probe-count: ~A~%" *probe-count*)
