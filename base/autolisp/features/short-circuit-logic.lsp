(setq probe-count 0)

(defun safe-divides (divisor dividend)
  (and (/= divisor 0) (= (rem dividend divisor) 0))
)

(defun probe-side-effect ()
  (setq probe-count (1+ probe-count))
  T
)

(setq div-ok (safe-divides 0 10))         ; nil without dividing by zero
(setq or-ok (or T (probe-side-effect)))   ; T with probe-count still 0
(princ (list div-ok or-ok probe-count))
