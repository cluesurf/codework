(defglobal probe-count 0)

(defun safe-divides (divisor dividend)
  (and (/= divisor 0) (= (mod dividend divisor) 0)))

(defun probe-side-effect ()
  (setq probe-count (+ probe-count 1))
  t)

(let ((a (safe-divides 0 10))
      (b (or t (probe-side-effect))))
  (format (standard-output) "~A ~A count=~D~%" a b probe-count))
