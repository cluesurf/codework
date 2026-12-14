(defn parity [n]
  (let [label (if (even? n) "even" "odd")]
    label))

(println (parity 4)) ; => even
(println (parity 7)) ; => odd
