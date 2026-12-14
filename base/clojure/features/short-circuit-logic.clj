(def probe-count (atom 0))

(defn probe-side-effect! []
  (swap! probe-count inc)
  true)

(defn safe-divides? [divisor dividend]
  (and (not (zero? divisor))
       (zero? (rem dividend divisor))))

(println (safe-divides? 0 10))           ; => false
(println (or true (probe-side-effect!))) ; => true
(println @probe-count)                   ; => 0
