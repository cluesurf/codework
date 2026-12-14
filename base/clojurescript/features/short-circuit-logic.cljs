(def probe-count (atom 0))

(defn safe-divides? [divisor dividend]
  (and (not= divisor 0) (zero? (mod dividend divisor))))

(defn probe-side-effect []
  (swap! probe-count inc)
  true)

(assert (false? (safe-divides? 0 10)))
(assert (true? (or true (probe-side-effect))))
(assert (= @probe-count 0))
