(setv probe-count 0)

(defn probe-side-effect []
  (global probe-count)
  (+= probe-count 1)
  True)

(defn safe-divides [divisor dividend]
  (and (!= divisor 0)
       (= (% dividend divisor) 0)))

(print (safe-divides 0 10))         ; => False
(print (or True (probe-side-effect))) ; => True
(print probe-count)                 ; => 0
