(def parity-label (n)
  (let label (if (even n) "even" "odd")
    label))

(prn (parity-label 14))
(prn (parity-label 9))
