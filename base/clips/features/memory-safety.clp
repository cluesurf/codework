; Reference-counted value sequences provide memory safety without tracing GC.
(deffunction sum-slice (?nums)
  (bind ?total 0)
  (progn$ (?n ?nums)
    (bind ?total (+ ?total ?n)))
  ?total)

(deffunction demo-safe-values ()
  (bind ?nums (create$ 2 4 6))
  (bind ?sum (sum-slice ?nums))
  (bind ?nums (create$ ?nums 8))
  (printout t "sum=" ?sum " len=" (length$ ?nums) crlf))

(demo-safe-values)
