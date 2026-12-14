(var probe-count 0)

(defn probe-side-effect []
  (++ probe-count)
  true)

(defn safe-divides [divisor dividend]
  (and (not= divisor 0)
       (= (% dividend divisor) 0)))

(print (safe-divides 0 10))             # false
(print (or true (probe-side-effect)))   # true
(print probe-count)                     # 0
