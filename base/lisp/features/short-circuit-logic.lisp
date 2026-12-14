(defparameter *probe-count* 0)

(defun safe-divides (divisor dividend)
  (and (/= divisor 0)
       (= (mod dividend divisor) 0)))

(defun probe-side-effect ()
  (incf *probe-count*)
  t)

(list (safe-divides 0 10)
      (or t (probe-side-effect))
      *probe-count*)
