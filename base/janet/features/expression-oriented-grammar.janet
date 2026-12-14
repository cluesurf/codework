(defn parity [number]
  (def label
    (if (even? number)
      "even"
      "odd"))
  label)

(print (parity 4)) # even
(print (parity 7)) # odd
