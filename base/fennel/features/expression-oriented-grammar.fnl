(fn parity [number]
  (local label (if (= (% number 2) 0) "even" "odd"))
  label)

(print (parity 4))
(print (parity 7))
