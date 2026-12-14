(= probe-count 0)

(def safe-divides (divisor dividend)
  (and (isnt divisor 0)
       (is (mod dividend divisor) 0)))

(def probe-side-effect ()
  (++ probe-count)
  t)

(prn (safe-divides 0 10))
(prn (or t (probe-side-effect)))
(prn probe-count)
