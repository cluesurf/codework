(var probe-count 0)

(fn safe-divides [divisor dividend]
  (and (not= divisor 0) (= (% dividend divisor) 0)))

(fn probe-side-effect []
  (set probe-count (+ probe-count 1))
  true)

(local zero-safe (safe-divides 0 10))
(local skipped (or true (probe-side-effect)))

(print zero-safe skipped probe-count)
