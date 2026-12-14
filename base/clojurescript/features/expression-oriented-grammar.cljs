(defn parity-label [n]
  (let [label (if (even? n) "even" "odd")]
    label))

(assert (= (parity-label 4) "even"))
(assert (= (parity-label 7) "odd"))
